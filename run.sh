#!/bin/bash
set -euo pipefail

# Health monitoring script for GRQ-health
# This script checks system health and updates docs/host-status/<HOST>.json
# Compatible with macOS, Ubuntu, and AWS Linux
# Automatically skips execution on AWS instances to avoid dead entries
# All AWS instances in this context are spot/temporary and would create dead entries
# Fixed machine type detection to handle corrupted output and encoding issues

BASE_DIR="$(cd -P "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

cd "${BASE_DIR}"

# Source shared git retry helpers (Issue #117) when present. They are
# loaded eagerly so commit_and_push can use them and so the script remains
# usable when the helpers directory has not yet been provisioned.
if [ -f "${BASE_DIR}/helpers/git-retry.sh" ]; then
    # shellcheck disable=SC1091
    . "${BASE_DIR}/helpers/git-retry.sh"
fi

# Source the log tail helper (Issue #211): only a bounded tail of the host
# log is ever committed, never the whole file.
if [ -f "${BASE_DIR}/helpers/log-tail.sh" ]; then
    # shellcheck disable=SC1091
    . "${BASE_DIR}/helpers/log-tail.sh"
fi

# Issue #221 — one seven-day retention rule for every published log.
if [ -f "${BASE_DIR}/helpers/log-retention.sh" ]; then
    # shellcheck disable=SC1091
    . "${BASE_DIR}/helpers/log-retention.sh"
fi

# Configuration
#
# Issue #213: a heartbeat writes this host's own document under
# docs/host-status/ (~2 KB) instead of rewriting the fleet-wide
# docs/index.json (~34 KB). The fleet-wide file is now read-only here: it is
# the migration seed for a host's first per-host write, and the dashboard keeps
# reading it for hosts still running an older checkout of run.sh.
JSON_FILE="docs/index.json"
HOST_STATUS_DIR="docs/host-status"
# Recovery copies live outside docs/ so they are never committed by the
# `git add docs/` in commit_and_push.
HEALTH_STATE_DIR="${BASE_DIR}/.health-state"
HEARTBEAT_THRESHOLD_HOURS=8
VERSION="1.1.37"

# Per-user stale threshold (in hours) used by the dashboard to flag hosts when an expected user is missing/stuck.
# IMPORTANT: The stale threshold must be significantly larger than the heartbeat threshold to avoid false positives.
# If processes run hourly and heartbeats update every X hours, marking as stale after exactly X hours
# would cause false positives. The stale threshold should be at least 3x the heartbeat threshold.
# Default: 24 hours (3x the 8-hour heartbeat threshold)
# Override via env var: GRQ_USER_STALE_HOURS
USER_STALE_HOURS_DEFAULT=24
USER_STALE_HOURS="${GRQ_USER_STALE_HOURS:-$USER_STALE_HOURS_DEFAULT}"

# Parse command line arguments
FORCE_UPDATE=false
NO_GIT=false
USER_OVERRIDE=""
while [[ $# -gt 0 ]]; do
    case $1 in
        --force|-f)
            FORCE_UPDATE=true
            shift
            ;;
        --no-git)
            NO_GIT=true
            shift
            ;;
        --user)
            USER_OVERRIDE="${2:-}"
            if [[ -z "$USER_OVERRIDE" ]]; then
                echo "Error: --user requires a value"
                exit 1
            fi
            shift 2
            ;;
        --help|-h)
            echo "Usage: $0 [OPTIONS]"
            echo "Options:"
            echo "  --force, -f    Force update regardless of last heartbeat time"
            echo "  --no-git       Skip git pull/commit/push (useful for local testing)"
            echo "  --user NAME    Override detected unix user (useful for local multi-user testing)"
            echo "  --help, -h     Show this help message"
            echo ""
            echo "Note: This script automatically skips execution on spot instances"
            echo "      to avoid creating dead entries in the health dashboard."
            exit 0
            ;;
        *)
            echo "Unknown option: $1"
            echo "Use --help for usage information"
            exit 1
            ;;
    esac
done

# Get current timestamp
CURRENT_TS=$(date +%s)

# Get hostname (same as other repo)
HOST=$(uname -n)
HOST=${HOST%%.*} # Trim everything after the first period
HOSTNAME=$HOST

# Current user (supports multi-user hosts where multiple unix accounts run this script)
# We record a heartbeat per user under the host entry to avoid one user's updates masking another user's stuck state.
RAW_USER="$(id -un 2>/dev/null || echo "${USER:-unknown}")"
if [[ -n "${USER_OVERRIDE}" ]]; then
    RAW_USER="${USER_OVERRIDE}"
fi
if [[ -z "${RAW_USER}" ]]; then
    RAW_USER="unknown"
fi
USER_KEY="${RAW_USER}"
# Sanitize for filenames (keep alnum, underscore, hyphen)
USER_SLUG="$(echo "${RAW_USER}" | tr ' ' '_' | tr -cd '[:alnum:]_-')"
if [[ -z "${USER_SLUG}" ]]; then
    USER_SLUG="unknown"
fi

# Function to detect if this is an AWS instance (all AWS instances are spot/temporary)
is_aws_instance() {
    # Check if we can reach AWS metadata service (only works on AWS EC2)
    if command -v curl >/dev/null 2>&1; then
        if curl -s --max-time 2 http://169.254.169.254/latest/meta-data/instance-id >/dev/null 2>&1; then
            return 0  # We're on an AWS instance
        fi
    fi
    
    return 1  # Not an AWS instance
}

# Check if this is an AWS instance and exit if so
# All AWS instances in this context are spot/temporary and should be skipped
# This prevents creating dead entries in the health dashboard from ephemeral instances
if is_aws_instance; then
    echo "Skipping health monitoring - this is an AWS instance (spot/temporary)"
    exit 0
fi

# Issue #136: Collect GPU metrics cross-platform (non-privileged only).
# Mirrors the CPU card: utilisation %, model, core count and memory in use.
# No sudo/powermetrics is used. Any value that cannot be read degrades to
# "N/A" so older chips, non-GPU hosts and non-NVIDIA hosts never error or
# block the scan. Sets the gpu_* variables in the caller's scope.
collect_gpu_info() {
    gpu_load="N/A"
    gpu_model="N/A"
    gpu_cores="N/A"
    gpu_memory="N/A"
    gpu_breakdown="N/A"

    if [[ "$OSTYPE" == "darwin"* ]]; then
        # Apple Silicon: live "Device Utilization %" and GPU memory in use via
        # ioreg (non-privileged). Unified memory means there is no dedicated
        # VRAM figure, so the in-use system memory is reported instead.
        if command -v ioreg >/dev/null 2>&1; then
            local ioaccel
            ioaccel=$(ioreg -r -d 1 -c IOAccelerator 2>/dev/null || echo "")
            if [[ -n "$ioaccel" ]]; then
                local gpu_util_raw gpu_mem_raw gpu_mem_gb
                # ioreg reports PerformanceStatistics as a single-line dict, e.g.
                #   ..."Device Utilization %"=4,..."In use system memory"=542097408}
                # so extract each key's value with a targeted grep -o rather than
                # splitting on "=". `|| true` keeps a no-match grep from aborting
                # the scan under `set -euo pipefail` (older chips lack these keys).
                gpu_util_raw=$( { echo "$ioaccel" | grep -o '"Device Utilization %"=[0-9]\{1,\}' | head -1 | tr -dc '0-9'; } 2>/dev/null || true)
                if [[ "$gpu_util_raw" =~ ^[0-9]+$ ]]; then
                    gpu_load="${gpu_util_raw}%"
                fi
                # Match the exact key (the closing quote before "=" excludes the
                # separate "In use system memory (driver)" entry).
                gpu_mem_raw=$( { echo "$ioaccel" | grep -o '"In use system memory"=[0-9]\{1,\}' | head -1 | tr -dc '0-9'; } 2>/dev/null || true)
                # Issue #207: convert bytes to GB with shell integer arithmetic
                # rather than bc. bc is absent on plenty of hosts, and its
                # `|| echo "0"` fallback silently reported "0 GB in use" instead
                # of the real figure. The 18-digit bound keeps the multiply below
                # the 64-bit range bash arithmetic wraps at.
                if [[ "$gpu_mem_raw" =~ ^[0-9]{1,18}$ ]] && [[ "$gpu_mem_raw" -gt 0 ]]; then
                    local gpu_mem_gib gpu_mem_hundredths
                    gpu_mem_gib=$((1024 * 1024 * 1024))
                    # Round to the nearest hundredth, then split into GB.dd.
                    gpu_mem_hundredths=$(( (gpu_mem_raw * 100 + gpu_mem_gib / 2) / gpu_mem_gib ))
                    printf -v gpu_mem_gb '%d.%02d' \
                        "$((gpu_mem_hundredths / 100))" "$((gpu_mem_hundredths % 100))"
                    gpu_memory="${gpu_mem_gb} GB in use"
                fi
            fi
        fi
        # GPU model + core count via system_profiler (non-privileged).
        if command -v system_profiler >/dev/null 2>&1; then
            local gpu_sp gpu_model_raw gpu_cores_raw
            gpu_sp=$(system_profiler SPDisplaysDataType 2>/dev/null || echo "")
            if [[ -n "$gpu_sp" ]]; then
                gpu_model_raw=$( { echo "$gpu_sp" | grep -i "Chipset Model:" | head -1 | sed 's/.*Chipset Model:[[:space:]]*//' | tr -d '\n'; } 2>/dev/null || true)
                if [[ -n "$gpu_model_raw" ]]; then
                    gpu_model="$gpu_model_raw"
                fi
                gpu_cores_raw=$( { echo "$gpu_sp" | grep -i "Total Number of Cores:" | head -1 | tr -dc '0-9'; } 2>/dev/null || true)
                if [[ "$gpu_cores_raw" =~ ^[0-9]+$ ]]; then
                    gpu_cores="$gpu_cores_raw"
                fi
            fi
        fi
    fi

    # NVIDIA (Linux/Windows): a single nvidia-smi call covers utilisation,
    # VRAM used/total, temperature and model. Overrides the defaults above when
    # present; if nvidia-smi is absent the host simply keeps "N/A".
    if command -v nvidia-smi >/dev/null 2>&1; then
        local gpu_smi gpu_util_n gpu_mem_used_n gpu_mem_total_n gpu_temp_n gpu_name_n
        gpu_smi=$( { nvidia-smi --query-gpu=utilization.gpu,memory.used,memory.total,temperature.gpu,name --format=csv,noheader,nounits 2>/dev/null | head -1; } || true)
        if [[ -n "$gpu_smi" ]]; then
            gpu_util_n=$(echo "$gpu_smi" | awk -F',' '{gsub(/ /,"",$1); print $1}')
            gpu_mem_used_n=$(echo "$gpu_smi" | awk -F',' '{gsub(/ /,"",$2); print $2}')
            gpu_mem_total_n=$(echo "$gpu_smi" | awk -F',' '{gsub(/ /,"",$3); print $3}')
            gpu_temp_n=$(echo "$gpu_smi" | awk -F',' '{gsub(/ /,"",$4); print $4}')
            gpu_name_n=$(echo "$gpu_smi" | awk -F',' '{sub(/^[[:space:]]*/,"",$5); print $5}')
            if [[ "$gpu_util_n" =~ ^[0-9]+$ ]]; then
                gpu_load="${gpu_util_n}%"
            fi
            if [[ "$gpu_mem_used_n" =~ ^[0-9]+$ ]] && [[ "$gpu_mem_total_n" =~ ^[0-9]+$ ]]; then
                gpu_memory="${gpu_mem_used_n} / ${gpu_mem_total_n} MB"
            fi
            if [[ "$gpu_temp_n" =~ ^[0-9]+$ ]]; then
                gpu_breakdown="${gpu_temp_n}°C"
            fi
            if [[ -n "$gpu_name_n" ]]; then
                gpu_model="$gpu_name_n"
            fi
        fi
    fi
}

# ---------------------------------------------------------------------------
# Issue #212: report the Vibe Coder worker's own state from the host.
#
# The "Vibe Coder:<host>" dashboard row is fed only by a heartbeat hook that
# runs inside the worker's container after a successful issue. When that hook
# breaks, the row goes red and looks exactly like a dead worker — which is how
# a GRQ-25 worker completed ~50 issues while the board called it dead. run.sh
# runs on the same host as the worker and can read what the worker says about
# itself, so the board can show "hooks failing" or "idle" instead of "dead".
#
# Everything below reads the worker's log directory only. Override it with
# VIBE_LOG_DIR (used by the tests).
# ---------------------------------------------------------------------------

# Convert a worker/launcher log timestamp to a Unix epoch, or 0 when it cannot
# be parsed. Accepts both shapes the logs use:
#   worker.log    "2026-09-16 08:58:34Z"
#   run_core.log  "2026-09-16T08:58:34Z"
# Handles GNU date (-d) and BSD/macOS date (-j -f) — never guesses a value.
vibe_ts_to_epoch() {
    local stamp="${1:-}"
    # Normalise to "YYYY-MM-DD HH:MM:SS" in UTC.
    stamp="${stamp//T/ }"
    stamp="${stamp%Z}"
    stamp="${stamp%% }"
    if [[ ! "$stamp" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}\ [0-9]{2}:[0-9]{2}:[0-9]{2}$ ]]; then
        echo "0"
        return 0
    fi
    local epoch=""
    if epoch=$(date -u -d "${stamp}Z" +%s 2>/dev/null); then
        : # GNU date
    elif epoch=$(date -u -j -f "%Y-%m-%d %H:%M:%S" "$stamp" +%s 2>/dev/null); then
        : # BSD date (macOS)
    else
        epoch=""
    fi
    if [[ "$epoch" =~ ^[0-9]+$ ]]; then
        echo "$epoch"
    else
        echo "0"
    fi
}

# Read a "name=<digits>" field out of a single log line, or 0 when absent.
vibe_log_field() {
    local line="${1:-}" name="${2:-}"
    local value
    value=$(echo "$line" | sed -nE "s/.*(^|[[:space:]])${name}=([0-9]+).*/\2/p" | head -1)
    if [[ "$value" =~ ^[0-9]+$ ]]; then
        echo "$value"
    else
        echo "0"
    fi
}

# Count matching lines as a bare JSON integer. grep -c exits 1 on "no match",
# which under `set -o pipefail` would otherwise append a second zero and emit
# "00" — not a number any JSON parser accepts.
vibe_count_matches() {
    local pattern="${1:-}" file="${2:-}"
    local count=""
    [ -r "$file" ] && count=$(grep -cE "$pattern" "$file" 2>/dev/null) || count=""
    count="${count//[^0-9]/}"
    echo "$(( 10#${count:-0} ))"
}

# The stderr of the most recent failing heartbeat hook. A failing callback logs
#   [<ts>] ERROR: [...] callback success (<path>) failed — exit 1, 189.1s
# followed by unprefixed stdout:/stderr: continuation lines, so the first
# stderr: line after the newest failing callback header is the actionable text.
vibe_hook_last_stderr() {
    local worker_log="${1:-}"
    [ -r "$worker_log" ] || return 0
    awk '
        /^\[[0-9][0-9][0-9][0-9]-/ {
            capture = ($0 ~ /callback (success|failure) \([^)]*\) failed/) ? 1 : 0
            next
        }
        capture && /^stderr: / { last = substr($0, 9); capture = 0 }
        END { if (last != "") print last }
    ' "$worker_log" 2>/dev/null || true
}

# Emit the worker state as a JSON object on stdout, or nothing at all when no
# worker is installed on this host (so non-worker hosts keep a clean record).
collect_vibe_coder_state() {
    local log_dir="${VIBE_LOG_DIR:-$HOME/logs}"
    local worker_log="$log_dir/worker.log"
    local pid_file="$log_dir/.run.pid"
    local core_log="$log_dir/run_core.log"
    local streaks_file="$log_dir/callback-failure-streaks.json"

    if [ ! -e "$worker_log" ] && [ ! -e "$pid_file" ]; then
        return 0
    fi

    # --- what the worker says about its own liveness -----------------------
    local worker_live_ts=0 last_success_ts=0 last_claim_ts=0
    if [ -r "$worker_log" ]; then
        local liveness_line
        liveness_line=$(grep '\[liveness\]' "$worker_log" 2>/dev/null | tail -1 || true)
        if [ -n "$liveness_line" ]; then
            worker_live_ts=$(vibe_log_field "$liveness_line" "live_epoch")
            last_success_ts=$(vibe_log_field "$liveness_line" "last_productive")
            last_claim_ts=$(vibe_log_field "$liveness_line" "last_idle_claimed")
        fi
    fi

    # --- is the launcher still running? ------------------------------------
    local run_pid_alive="false"
    if [ -r "$pid_file" ]; then
        local run_pid
        run_pid=$(tr -cd '0-9' < "$pid_file" 2>/dev/null || true)
        if [ -n "$run_pid" ] && kill -0 "$run_pid" 2>/dev/null; then
            run_pid_alive="true"
        fi
    fi

    # --- failing heartbeat hooks -------------------------------------------
    local hook_success=0 hook_failure=0 hook_since_ts=0 hook_stderr=""
    if [ -r "$worker_log" ]; then
        hook_success=$(vibe_count_matches 'callback success \([^)]*\) failed' "$worker_log")
        hook_failure=$(vibe_count_matches 'callback failure \([^)]*\) failed' "$worker_log")

        local first_failure_line
        first_failure_line=$(grep -m1 -E 'callback (success|failure) \([^)]*\) failed' "$worker_log" 2>/dev/null || true)
        if [ -n "$first_failure_line" ]; then
            local first_stamp
            first_stamp=$(echo "$first_failure_line" | sed -nE 's/^\[([^]]+)\].*/\1/p')
            hook_since_ts=$(vibe_ts_to_epoch "$first_stamp")
        fi
        hook_stderr=$(vibe_hook_last_stderr "$worker_log")
    fi

    # The worker publishes its own consecutive callback-failure streak
    # (stSoftwareAU/VibeCoder#2297). It is authoritative where it exists: it
    # survives worker-log rotation, which the log scan above does not.
    if [ -r "$streaks_file" ] && command -v jq >/dev/null 2>&1; then
        local streak_success streak_failure
        streak_success=$(jq -r '.events.success.streak // empty' "$streaks_file" 2>/dev/null || true)
        streak_failure=$(jq -r '.events.failure.streak // empty' "$streaks_file" 2>/dev/null || true)
        [[ "$streak_success" =~ ^[0-9]+$ ]] && hook_success="$streak_success"
        [[ "$streak_failure" =~ ^[0-9]+$ ]] && hook_failure="$streak_failure"
    fi

    # --- when the launcher last reset the work volume ----------------------
    # A reset wipes the hooks' GRQ-health checkout, which is what broke the
    # heartbeat on GRQ-25 (GRQ-VibeCoder #31) — so it explains a hook failure.
    local volume_reset_ts=0
    if [ -r "$core_log" ]; then
        local reset_line
        reset_line=$(grep 'work-volume: recreating ' "$core_log" 2>/dev/null | tail -1 || true)
        if [ -n "$reset_line" ]; then
            volume_reset_ts=$(vibe_ts_to_epoch "${reset_line%% *}")
        fi
    fi

    # --- emit --------------------------------------------------------------
    # Bound the stderr excerpt: it is a dashboard hint, not a log viewer.
    if [ ${#hook_stderr} -gt 300 ]; then
        hook_stderr="${hook_stderr:0:300}"
    fi
    local hook_stderr_escaped
    hook_stderr_escaped=$(printf '%s' "$hook_stderr" | sed 's/\\/\\\\/g; s/"/\\"/g; s/\t/\\t/g; s/\r/\\r/g')

    printf '{"worker_live_ts": %s, "last_success_ts": %s, "last_claim_ts": %s, "run_pid_alive": %s, "hook_failures": {"success": %s, "failure": %s, "since_ts": %s, "last_stderr": "%s"}, "volume_reset_ts": %s}' \
        "$worker_live_ts" "$last_success_ts" "$last_claim_ts" "$run_pid_alive" \
        "$hook_success" "$hook_failure" "$hook_since_ts" "$hook_stderr_escaped" \
        "$volume_reset_ts"
}

# Function to get system information
get_system_info() {
    # Ensure /usr/sbin is in PATH for macOS (needed for sysctl)
    if [[ "$OSTYPE" == "darwin"* ]] && [[ ":$PATH:" != *":/usr/sbin:"* ]]; then
        export PATH="/usr/sbin:$PATH"
    fi
    
    # Get uptime in seconds
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS: use sysctl for accurate uptime
        boot_time=$(sysctl -n kern.boottime | awk -F'[ ,]' '{print $4}')
        now_time=$(date +%s)
        if [[ -n "$boot_time" && -n "$now_time" ]]; then
            uptime_sec=$((now_time - boot_time))
        else
            uptime_sec=0
        fi
    else
        # Linux: use /proc/uptime for accurate uptime
        if [ -f /proc/uptime ]; then
            uptime_sec=$(cat /proc/uptime | awk '{print int($1)}')
        else
            # Fallback to parsing uptime command
            uptime_output=$(uptime)
            # Extract the uptime part after "up"
            uptime_part=$(echo "$uptime_output" | sed -n 's/.*up \([^,]*\).*/\1/p')
            
            # Parse different formats: "2 days, 3:45", "3:45", "45 min", "2 hours", etc.
            if [[ $uptime_part =~ ([0-9]+)\ days? ]]; then
                days=${BASH_REMATCH[1]}
            else
                days=0
            fi
            
            if [[ $uptime_part =~ ([0-9]+):([0-9]+) ]]; then
                hours=${BASH_REMATCH[1]}
                mins=${BASH_REMATCH[2]}
            elif [[ $uptime_part =~ ([0-9]+)\ hours? ]]; then
                hours=${BASH_REMATCH[1]}
                mins=0
            elif [[ $uptime_part =~ ([0-9]+)\ min ]]; then
                hours=0
                mins=${BASH_REMATCH[1]}
            else
                hours=0
                mins=0
            fi
            
            uptime_sec=$((days * 86400 + hours * 3600 + mins * 60))
        fi
    fi
    
    # Get disk space - cross-platform approach
    if command -v df >/dev/null 2>&1; then
        if [[ "$OSTYPE" == "darwin"* ]]; then
            # macOS - check the main data volume (/System/Volumes/Data) which contains user data
            # This is more accurate than checking the current directory which might be on system volume
            df_output=$(df -h "/System/Volumes/Data" 2>/dev/null | awk 'NR==2')
            if [[ -z "$df_output" ]]; then
                # Fallback to current directory if data volume not accessible
                current_dir=$(pwd)
                df_output=$(df -h "$current_dir" | awk 'NR==2')
            fi
            
            # macOS - handle Gi suffix
            total_disk=$(echo "$df_output" | awk '{print $2}' | sed 's/Gi//')
            free_disk_space=$(echo "$df_output" | awk '{print $4}' | sed 's/Gi//')
            used_disk=$(echo "$df_output" | awk '{print $3}' | sed 's/Gi//')
        else
            # Linux/AWS - find the largest available storage
            # First try to find the main data partition (usually the largest)
            largest_fs=""
            largest_size=0
            
            # Get all mounted filesystems and find the largest one
            while IFS= read -r line; do
                if [[ "$line" =~ ^/dev/ ]]; then
                    # Extract size and convert to GB for comparison
                    size_str=$(echo "$line" | awk '{print $2}')
                    size_gb=0
                    
                    # Convert different units to GB for comparison
                    if [[ "$size_str" =~ ([0-9]+)T ]]; then
                        size_gb=$((${BASH_REMATCH[1]} * 1024))
                    elif [[ "$size_str" =~ ([0-9]+)G ]]; then
                        size_gb=${BASH_REMATCH[1]}
                    elif [[ "$size_str" =~ ([0-9]+)M ]]; then
                        size_gb=$((${BASH_REMATCH[1]} / 1024))
                    fi
                    
                    # Skip very small filesystems (boot, efi, tmpfs, etc.)
                    if [[ $size_gb -gt 10 && $size_gb -gt $largest_size ]]; then
                        largest_fs="$line"
                        largest_size=$size_gb
                    fi
                fi
            done < <(df -h | grep -E '^/dev/')
            
            # Use the largest filesystem found, or fallback to current directory
            if [[ -n "$largest_fs" ]]; then
                df_output="$largest_fs"
            else
                # Fallback to current directory
                current_dir=$(pwd)
                df_output=$(df -h "$current_dir" | awk 'NR==2')
            fi
            
            # Linux/AWS - handle G suffix and other variations
            total_disk=$(echo "$df_output" | awk '{print $2}' | sed 's/G//; s/Ti//; s/Mi//')
            free_disk_space=$(echo "$df_output" | awk '{print $4}' | sed 's/G//; s/Ti//; s/Mi//')
            used_disk=$(echo "$df_output" | awk '{print $3}' | sed 's/G//; s/Ti//; s/Mi//')            
        fi
        
        # Calculate used disk space percentage - handle different units
        # Use df's formula: used / (used + available) to match df -h output
        if [[ "$total_disk" =~ ^[0-9]+$ && "$used_disk" =~ ^[0-9]+$ && "$free_disk_space" =~ ^[0-9]+$ ]]; then
            used_disk_percent=$(echo "scale=1; $used_disk * 100 / ($used_disk + $free_disk_space)" | bc -l 2>/dev/null || echo "0")
            total_disk_gb=$total_disk
        else
            used_disk_percent="0"
            total_disk_gb="0"
        fi
    else
        free_disk_space="unknown"
        used_disk_percent="0"
        total_disk_gb="0"
    fi
    
    # Get memory usage - cross-platform
    if command -v free >/dev/null 2>&1; then
        # Linux (Ubuntu/AWS) - use free command
        total_mem=$(free -m | awk 'NR==2{print $2}')
        used_mem=$(free -m | awk 'NR==2{print $3}')
        if [[ -n "$total_mem" && "$total_mem" -gt 0 ]]; then
            mem_usage_percent=$(echo "scale=1; $used_mem * 100 / $total_mem" | bc -l 2>/dev/null || echo "0")
            # Convert MB to GB for display
            total_mem_gb=$(echo "scale=1; $total_mem / 1024" | bc -l 2>/dev/null || echo "0")
        else
            mem_usage_percent="0"
            total_mem_gb="0"
        fi
    elif command -v vm_stat >/dev/null 2>&1; then
        # macOS - improved memory calculation
        vm_stat_output=$(vm_stat)
        total_mem=$(sysctl -n hw.memsize 2>/dev/null | awk '{print $1 / 1024 / 1024 / 1024}')
        if [[ -z "$total_mem" || "$total_mem" = "0" ]]; then
            total_mem=0
            total_mem_gb=0
            mem_usage_percent="0"
        else
            total_mem_gb=$total_mem
            
            # Calculate used memory from vm_stat
            active_pages=$(echo "$vm_stat_output" | awk '/Pages active:/ {print $3}' | tr -d '.')
            wired_pages=$(echo "$vm_stat_output" | awk '/Pages wired down:/ {print $4}' | tr -d '.')
            compressed_pages=$(echo "$vm_stat_output" | awk '/Pages occupied by compressor:/ {print $5}' | tr -d '.')
            
            if [[ -n "$active_pages" && -n "$wired_pages" && -n "$compressed_pages" ]]; then
                used_mem_gb=$(echo "scale=2; ($active_pages + $wired_pages + $compressed_pages) * 4096 / 1024 / 1024 / 1024" | bc -l 2>/dev/null || echo "0")
                mem_usage_percent=$(echo "scale=1; $used_mem_gb * 100 / $total_mem" | bc -l 2>/dev/null || echo "0")
            else
                mem_usage_percent="0"
            fi
        fi
    else
        # Fallback for other systems
        mem_usage_percent="0"
        total_mem_gb="0"
    fi
    
    # Get CPU cores count - cross-platform
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS
        cpu_cores=$(sysctl -n hw.ncpu 2>/dev/null || echo "1")
    else
        # Linux (Ubuntu/AWS) - try multiple methods
        if command -v nproc >/dev/null 2>&1; then
            cpu_cores=$(nproc 2>/dev/null || echo "1")
        elif [ -f /proc/cpuinfo ]; then
            cpu_cores=$(grep -c processor /proc/cpuinfo 2>/dev/null || echo "1")
        elif command -v lscpu >/dev/null 2>&1; then
            cpu_cores=$(lscpu | grep "CPU(s):" | awk '{print $2}' 2>/dev/null || echo "1")
        else
            cpu_cores="1"
        fi
    fi
    
    # Ensure cpu_cores is a valid number
    if [[ ! "$cpu_cores" =~ ^[0-9]+$ ]] || [[ "$cpu_cores" -lt 1 ]]; then
        cpu_cores="1"
    fi
    
    # Get machine type and CPU speed - cross-platform
    machine_type=""
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS - get machine type using system_profiler with multiple fallbacks
        machine_type=$(system_profiler SPHardwareDataType 2>/dev/null | grep "Model Name:" | sed 's/.*Model Name: //' | tr -d '\n' || echo "")
        
        # If that fails, try alternative methods
        if [[ -z "$machine_type" ]]; then
            # Try getting the model identifier and map it (macOS only)
            model_id=""
            if command -v sysctl >/dev/null 2>&1; then
                model_id=$(sysctl -n hw.model 2>/dev/null || echo "")
            fi
            if [[ -n "$model_id" ]]; then
                case "$model_id" in
                    "Mac14,2") machine_type="MacBook Pro (M2 Pro)" ;;
                    "Mac14,3") machine_type="MacBook Pro (M2 Max)" ;;
                    "Mac14,5") machine_type="Mac mini (M2)" ;;
                    "Mac14,6") machine_type="Mac mini (M2 Pro)" ;;
                    "Mac14,7") machine_type="MacBook Air (M2)" ;;
                    "Mac14,8") machine_type="MacBook Air (M2)" ;;
                    "Mac14,9") machine_type="MacBook Pro (M2)" ;;
                    "Mac14,10") machine_type="MacBook Pro (M2)" ;;
                    "Mac14,11") machine_type="MacBook Pro (M2 Pro)" ;;
                    "Mac14,12") machine_type="MacBook Pro (M2 Max)" ;;
                    "Mac14,13") machine_type="Mac Studio (M2 Max)" ;;
                    "Mac14,14") machine_type="Mac Studio (M2 Ultra)" ;;
                    "Mac14,15") machine_type="Mac Pro (M2 Ultra)" ;;
                    "Mac14,16") machine_type="MacBook Pro (M3)" ;;
                    "Mac14,17") machine_type="MacBook Pro (M3 Pro)" ;;
                    "Mac14,18") machine_type="MacBook Pro (M3 Max)" ;;
                    "Mac14,19") machine_type="MacBook Air (M3)" ;;
                    "Mac14,20") machine_type="MacBook Air (M3)" ;;
                    "Mac14,21") machine_type="Mac mini (M3)" ;;
                    "Mac14,22") machine_type="Mac mini (M3 Pro)" ;;
                    "Mac14,23") machine_type="MacBook Pro (M3)" ;;
                    "Mac14,24") machine_type="MacBook Pro (M3 Pro)" ;;
                    "Mac14,25") machine_type="MacBook Pro (M3 Max)" ;;
                    "Mac14,26") machine_type="MacBook Pro (M3 Max)" ;;
                    "Mac14,27") machine_type="MacBook Air (M3)" ;;
                    "Mac14,28") machine_type="MacBook Air (M3)" ;;
                    "Mac14,29") machine_type="Mac mini (M3)" ;;
                    "Mac14,30") machine_type="Mac mini (M3 Pro)" ;;
                    "Mac14,31") machine_type="Mac Studio (M3 Max)" ;;
                    "Mac14,32") machine_type="Mac Studio (M3 Ultra)" ;;
                    "Mac15,1") machine_type="MacBook Air (M3)" ;;
                    "Mac15,2") machine_type="MacBook Air (M3)" ;;
                    "Mac15,3") machine_type="MacBook Pro (M3)" ;;
                    "Mac15,4") machine_type="MacBook Pro (M3 Pro)" ;;
                    "Mac15,5") machine_type="MacBook Pro (M3 Max)" ;;
                    "Mac15,6") machine_type="MacBook Pro (M3 Max)" ;;
                    "Mac15,7") machine_type="Mac mini (M3)" ;;
                    "Mac15,8") machine_type="Mac mini (M3 Pro)" ;;
                    "Mac15,9") machine_type="Mac Studio (M3 Max)" ;;
                    "Mac15,10") machine_type="Mac Studio (M3 Ultra)" ;;
                    "Mac15,11") machine_type="Mac Pro (M3 Ultra)" ;;
                    "Mac15,12") machine_type="Mac Pro (M3 Ultra)" ;;
                    *) machine_type="Mac ($model_id)" ;;
                esac
            fi
        fi
        
        # If still no machine type, try one more fallback
        if [[ -z "$machine_type" ]]; then
            # Try getting the marketing name
            machine_type=$(system_profiler SPHardwareDataType 2>/dev/null | grep "Marketing Name:" | sed 's/.*Marketing Name: //' | tr -d '\n' || echo "")
        fi
    else
        # Linux/Ubuntu - try multiple methods to get machine type
        if [ -f /sys/class/dmi/id/product_name ]; then
            # Modern Linux systems with DMI
            machine_type=$(cat /sys/class/dmi/id/product_name 2>/dev/null | tr -d '\n' | tr -cd '[:print:][:space:]' || echo "")
        elif [ -f /proc/device-tree/model ]; then
            # ARM-based systems (like Raspberry Pi)
            machine_type=$(cat /proc/device-tree/model 2>/dev/null | tr -d '\n' | tr -cd '[:print:][:space:]' || echo "")
        elif command -v dmidecode >/dev/null 2>&1; then
            # Use dmidecode if available
            machine_type=$(dmidecode -s system-product-name 2>/dev/null | tr -d '\n' | tr -cd '[:print:][:space:]' || echo "")
        elif [ -f /etc/machine-info ]; then
            # Some systems store machine info here
            machine_type=$(grep "PRETTY_HOSTNAME" /etc/machine-info 2>/dev/null | sed 's/PRETTY_HOSTNAME=//' | tr -d '\n' | tr -cd '[:print:][:space:]' || echo "")
        fi
               
        # Clean up the machine type string
        if [[ -n "$machine_type" ]]; then
            # Remove common prefixes and clean up
            machine_type=$(echo "$machine_type" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//' | sed 's/^Dell Inc\. //; s/^HP //; s/^Lenovo //; s/^ASUSTeK //; s/^GIGABYTE //; s/^MSI //')
            
            # Validate and sanitize the machine type string
            # Remove any non-printable characters and ensure it's a valid string
            machine_type=$(echo "$machine_type" | tr -cd '[:print:][:space:]' | sed 's/[[:space:]]*$//')
            
            # If the result is empty, contains only whitespace, or is corrupted, set a fallback
            # Allow common characters in machine names: alphanumeric, spaces, hyphens, parentheses, periods, underscores, colons
            if [[ -z "$machine_type" ]] || [[ "$machine_type" =~ ^[[:space:]]*$ ]] || [[ "$machine_type" =~ [^[:alnum:][:space:]-()._:] ]]; then
                # Log debug info before setting to Unknown
                machine_type="Unknown"
            fi
        fi
        
        # If no machine type was detected, use uname as fallback
        if [[ -z "$machine_type" ]]; then
            uname_output=$(uname -a 2>/dev/null || echo "")
            if [[ -n "$uname_output" ]]; then
                # Extract useful information from uname -a
                # Format: Linux hostname kernel version architecture
                hostname_part=$(echo "$uname_output" | awk '{print $2}')
                arch_part=$(echo "$uname_output" | awk '{print $(NF-1)}')
                kernel_part=$(echo "$uname_output" | awk '{print $3}' | cut -d'-' -f1)
                
                # Create a descriptive machine type from uname info
                machine_type="Linux ($hostname_part, $arch_part, kernel $kernel_part)"
            else
                machine_type="Unknown"
            fi
        fi
    fi
    
    # Get CPU speed - cross-platform
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS - use sysctl for CPU frequency
        cpu_speed_raw=$(sysctl -n hw.cpufrequency 2>/dev/null || echo "0")
        if [[ "$cpu_speed_raw" =~ ^[0-9]+$ ]] && [[ "$cpu_speed_raw" -gt 0 ]]; then
            # Convert Hz to GHz
            cpu_speed=$(echo "scale=2; $cpu_speed_raw / 1000000000" | bc -l 2>/dev/null || echo "0")
            cpu_speed="${cpu_speed} GHz"
        else
            # Try alternative method for Apple Silicon
            cpu_speed_raw=$(sysctl -n hw.cpufrequency_max 2>/dev/null || echo "0")
            if [[ "$cpu_speed_raw" =~ ^[0-9]+$ ]] && [[ "$cpu_speed_raw" -gt 0 ]]; then
                cpu_speed=$(echo "scale=2; $cpu_speed_raw / 1000000000" | bc -l 2>/dev/null || echo "0")
                cpu_speed="${cpu_speed} GHz"
            else
                # For Apple Silicon, get the processor model name
                cpu_name=$(sysctl -n machdep.cpu.brand_string 2>/dev/null || echo "")
                if [[ "$cpu_name" == *"Apple"* ]]; then
                    # Extract the processor model (M1, M2, M3, etc.) with variant using grep
                    processor_model=$(echo "$cpu_name" | grep -o "M[0-9]\+[[:space:]]*[A-Za-z]*" | head -1)
                    if [[ -n "$processor_model" ]]; then
                        cpu_speed="$processor_model"
                    else
                        # Try A-series processors
                        processor_model=$(echo "$cpu_name" | grep -o "A[0-9]\+[[:space:]]*[A-Za-z]*" | head -1)
                        if [[ -n "$processor_model" ]]; then
                            cpu_speed="$processor_model"
                        else
                            # Log debug info before falling back to generic "Apple Silicon"
                            cpu_speed="Apple Silicon"
                        fi
                    fi
                else
                    # Log debug info before setting to unknown
                    cpu_speed="unknown"
                fi
            fi
        fi
    else
        # Linux - try multiple methods
        if command -v lscpu >/dev/null 2>&1; then
            # Use lscpu for CPU frequency
            cpu_speed_raw=$(lscpu | grep "CPU MHz:" | awk '{print $3}' 2>/dev/null || echo "0")
            if [[ "$cpu_speed_raw" =~ ^[0-9]*\.?[0-9]+$ ]] && [[ $(echo "$cpu_speed_raw > 0" | bc -l 2>/dev/null || echo "0") -eq 1 ]]; then
                # Convert MHz to GHz
                cpu_speed=$(echo "scale=2; $cpu_speed_raw / 1000" | bc -l 2>/dev/null || echo "0")
                cpu_speed="${cpu_speed} GHz"
            else
                # Try max frequency
                cpu_speed_raw=$(lscpu | grep "CPU max MHz:" | awk '{print $4}' 2>/dev/null || echo "0")
                if [[ "$cpu_speed_raw" =~ ^[0-9]*\.?[0-9]+$ ]] && [[ $(echo "$cpu_speed_raw > 0" | bc -l 2>/dev/null || echo "0") -eq 1 ]]; then
                    cpu_speed=$(echo "scale=2; $cpu_speed_raw / 1000" | bc -l 2>/dev/null || echo "0")
                    cpu_speed="${cpu_speed} GHz"
                else
                    # Log debug info before setting to unknown
                    cpu_speed="unknown"
                fi
            fi
        elif [ -f /proc/cpuinfo ]; then
            # Use /proc/cpuinfo for CPU frequency
            cpu_speed_raw=$(grep "cpu MHz" /proc/cpuinfo | head -1 | awk '{print $4}' 2>/dev/null || echo "0")
            if [[ "$cpu_speed_raw" =~ ^[0-9]*\.?[0-9]+$ ]] && [[ $(echo "$cpu_speed_raw > 0" | bc -l 2>/dev/null || echo "0") -eq 1 ]]; then
                # Convert MHz to GHz
                cpu_speed=$(echo "scale=2; $cpu_speed_raw / 1000" | bc -l 2>/dev/null || echo "0")
                cpu_speed="${cpu_speed} GHz"
            else
                # Log debug info before setting to unknown
                cpu_speed="unknown"
            fi
        else
            # Log debug info before setting to unknown
            cpu_speed="unknown"
        fi
    fi
    
    # Check if bc is available for calculations.
    # Issue #214: this function's stdout is captured by update_json and fed to
    # `jq --argjson`, so every diagnostic must go to stderr — a warning on
    # stdout corrupts the health document and the update fails.
    if ! command -v bc >/dev/null 2>&1; then
        echo "Warning: bc not found. Some calculations may be simplified." >&2
        echo "Installation:" >&2
        echo "  macOS: brew install bc" >&2
        echo "  Ubuntu/Debian: sudo apt-get install bc" >&2
        echo "  Amazon Linux: sudo yum install bc" >&2
    fi
    
    # Get load averages (1, 5, 15 minute averages) for detailed breakdown
    # Handle both formats: "load average:" and "load averages:"
    load_avg_1=$(uptime | sed -E 's/.*load average[s]?: //' | awk '{print $1}' | sed 's/,//')
    load_avg_5=$(uptime | sed -E 's/.*load average[s]?: //' | awk '{print $2}' | sed 's/,//')
    load_avg_15=$(uptime | sed -E 's/.*load average[s]?: //' | awk '{print $3}' | sed 's/,//')
    
    # Calculate load average percentages (load per core)
    load_1_percent=$(echo "scale=1; $load_avg_1 * 100 / $cpu_cores" | bc -l 2>/dev/null || echo "0")
    load_5_percent=$(echo "scale=1; $load_avg_5 * 100 / $cpu_cores" | bc -l 2>/dev/null || echo "0")
    load_15_percent=$(echo "scale=1; $load_avg_15 * 100 / $cpu_cores" | bc -l 2>/dev/null || echo "0")
    
    load_averages="${load_1_percent}% (1m), ${load_5_percent}% (5m), ${load_15_percent}% (15m)"
    
    # Get CPU breakdown for detailed analysis (cross-platform)
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS - use top command to get detailed CPU usage
        cpu_info=$(top -l 1 | grep "CPU usage")
        if [[ -n "$cpu_info" ]]; then
            # Extract user, system, and idle percentages
            cpu_user=$(echo "$cpu_info" | awk '{print $3}' | sed 's/%//')
            cpu_sys=$(echo "$cpu_info" | awk '{print $5}' | sed 's/%//')
            cpu_idle=$(echo "$cpu_info" | awk '{print $7}' | sed 's/%//')
            cpu_breakdown="${cpu_user}% user, ${cpu_sys}% sys, ${cpu_idle}% idle"
        else
            # Log debug info before setting cpu_breakdown to unknown
            cpu_breakdown="unknown"
        fi
    else
        # Linux - try multiple methods for current CPU usage breakdown
        if command -v mpstat >/dev/null 2>&1; then
            cpu_load_raw=$(mpstat 1 1 | awk 'END {print 100-$NF}' | sed 's/,/./')
            if [[ "$cpu_load_raw" =~ ^[0-9]*\.?[0-9]+$ ]]; then
                cpu_breakdown="mpstat: ${cpu_load_raw}%"
            else
                # Log debug info before setting cpu_breakdown to unknown
                cpu_breakdown="unknown"
            fi
        elif command -v top >/dev/null 2>&1; then
            cpu_load_raw=$(top -bn1 | grep -E "Cpu\(s\)|%Cpu" | head -1 | awk '{print $2}' | sed 's/%us,//; s/,/./')
            if [[ "$cpu_load_raw" =~ ^[0-9]*\.?[0-9]+$ ]]; then
                cpu_breakdown="top: ${cpu_load_raw}%"
            else
                # Log debug info before setting cpu_breakdown to unknown
                cpu_breakdown="unknown"
            fi
        else
            # Log debug info before setting cpu_breakdown to unknown
            cpu_breakdown="unknown"
        fi
    fi
    
    # Use 15-minute load average as the primary CPU load metric
    # This gives a better picture of system load over time rather than instantaneous usage
    cpu_load_percent=$load_15_percent
    
    # Ensure CPU usage is a valid number (load averages can exceed 100% under heavy load)
    if [[ ! "$cpu_load_percent" =~ ^[0-9]*\.?[0-9]+$ ]]; then
        cpu_load_percent="0"
    fi
    
    cpu_load="${cpu_load_percent}%"

    # Issue #136: Collect GPU metrics (sets gpu_load/gpu_model/gpu_cores/
    # gpu_memory/gpu_breakdown). Always non-privileged; unreadable values
    # degrade to "N/A" rather than blocking the scan.
    collect_gpu_info

    # Get timezone
    timezone=$(date +%Z)
    
    # Get OS info - cross-platform
    if [[ "$OSTYPE" == "darwin"* ]]; then
        os_info=$(sw_vers -productName 2>/dev/null || echo "macOS")
        os_version=$(sw_vers -productVersion 2>/dev/null || echo "unknown")
    else
        # Linux - try multiple methods
        # Save script's VERSION variable to prevent it from being overwritten by sourcing OS files
        local script_version="$VERSION"
        if [ -f /etc/os-release ]; then
            # Modern Linux systems - source the file and get proper version info
            source /etc/os-release  # skip: Linux-only file, guarded by the [ -f ] test above
            os_info="${NAME:-}"
            # Use VERSION_ID for version number, fallback to VERSION for descriptive version
            # Note: VERSION from /etc/os-release might overwrite script's VERSION, so we restore it after
            if [ -n "${VERSION_ID:-}" ]; then
                os_version="$VERSION_ID"
            elif [ -n "${VERSION:-}" ]; then
                os_version="$VERSION"
            else
                os_version="unknown"
            fi
            # Restore script's VERSION variable
            VERSION="$script_version"
        elif [ -f /etc/lsb-release ]; then
            # Ubuntu/Debian
            source /etc/lsb-release  # skip: Linux-only file, guarded by the [ -f ] test above
            os_info="${DISTRIB_ID:-}"
            os_version="${DISTRIB_RELEASE:-}"
            # Restore script's VERSION variable (in case it was somehow affected)
            VERSION="$script_version"
        elif [ -f /etc/redhat-release ]; then
            # RHEL/CentOS/Amazon Linux
            os_info=$(cat /etc/redhat-release | awk '{print $1}')
            os_version=$(cat /etc/redhat-release | awk '{print $3}')
        else
            # Fallback
            os_info=$(uname -s)
            os_version=$(uname -r)
        fi
    fi
    
    # Get network connectivity and IP addresses
    network_status="unknown"
    ip_addresses=""
    
    if command -v ping >/dev/null 2>&1; then
        if ping -c 1 8.8.8.8 >/dev/null 2>&1; then
            network_status="connected"
            
            # Get IP addresses for different interfaces
            if [[ "$OSTYPE" == "darwin"* ]]; then
                # macOS: use ifconfig to get IP addresses
                wifi_ip=$(ifconfig en0 2>/dev/null | grep "inet " | awk '{print $2}' | head -1)
                ethernet_ip=$(ifconfig en1 2>/dev/null | grep "inet " | awk '{print $2}' | head -1)
                
                # Also check for other common interface names
                if [[ -z "$wifi_ip" ]]; then
                    wifi_ip=$(ifconfig en2 2>/dev/null | grep "inet " | awk '{print $2}' | head -1)
                fi
                if [[ -z "$ethernet_ip" ]]; then
                    ethernet_ip=$(ifconfig en3 2>/dev/null | grep "inet " | awk '{print $2}' | head -1)
                fi
                
                # Build IP address string
                if [[ -n "$wifi_ip" && -n "$ethernet_ip" ]]; then
                    ip_addresses="WiFi: $wifi_ip, Eth: $ethernet_ip"
                elif [[ -n "$wifi_ip" ]]; then
                    ip_addresses="WiFi: $wifi_ip"
                elif [[ -n "$ethernet_ip" ]]; then
                    ip_addresses="Eth: $ethernet_ip"
                fi
            else
                # Linux: use ip command or ifconfig
                if command -v ip >/dev/null 2>&1; then
                    # Modern Linux with ip command
                    wifi_ip=$(ip addr show 2>/dev/null | grep -E "inet .* wlan|inet .* wifi" | awk '{print $2}' | cut -d'/' -f1 | head -1)
                    ethernet_ip=$(ip addr show 2>/dev/null | grep -E "inet .* eth|inet .* enp|inet .* ens" | awk '{print $2}' | cut -d'/' -f1 | head -1)
                    
                    # If no specific interface found, get any non-loopback IP
                    if [[ -z "$wifi_ip" && -z "$ethernet_ip" ]]; then
                        all_ips=$(ip addr show 2>/dev/null | grep "inet " | grep -v "127.0.0.1" | awk '{print $2}' | cut -d'/' -f1 | tr '\n' ' ' | sed 's/ *$//')
                        if [[ -n "$all_ips" ]]; then
                            ip_addresses="$all_ips"
                        fi
                    else
                        # Build IP address string
                        if [[ -n "$wifi_ip" && -n "$ethernet_ip" ]]; then
                            ip_addresses="WiFi: $wifi_ip, Eth: $ethernet_ip"
                        elif [[ -n "$wifi_ip" ]]; then
                            ip_addresses="WiFi: $wifi_ip"
                        elif [[ -n "$ethernet_ip" ]]; then
                            ip_addresses="Eth: $ethernet_ip"
                        fi
                    fi
                else
                    # Fallback to ifconfig for older Linux systems
                    wifi_ip=$(ifconfig 2>/dev/null | grep -E "inet .* wlan|inet .* wifi" | awk '{print $2}' | head -1)
                    ethernet_ip=$(ifconfig 2>/dev/null | grep -E "inet .* eth|inet .* enp|inet .* ens" | awk '{print $2}' | head -1)
                    
                    # Build IP address string
                    if [[ -n "$wifi_ip" && -n "$ethernet_ip" ]]; then
                        ip_addresses="WiFi: $wifi_ip, Eth: $ethernet_ip"
                    elif [[ -n "$wifi_ip" ]]; then
                        ip_addresses="WiFi: $wifi_ip"
                    elif [[ -n "$ethernet_ip" ]]; then
                        ip_addresses="Eth: $ethernet_ip"
                    fi
                fi
            fi
        else
            network_status="disconnected"
        fi
    fi
    
    # Scan for exceptions in log file
    scan_log_errors
    
    # Check GRQ environment configuration
    config_warning=""
    ENV_FILE="$BASE_DIR/../GRQ/.env"
    if [ -f "$ENV_FILE" ]; then
        # Check for presence of at least one required variable
        if ! grep -Eq '^[[:space:]]*(PRIMARY_READ_URL|TRAINING_WRITE_URL)[[:space:]]*=' "$ENV_FILE"; then
            config_warning="Missing PRIMARY_READ_URL or TRAINING_WRITE_URL in ../GRQ/.env"
        fi
    else
        config_warning="Missing ../GRQ/.env"
    fi
    
    # Ensure uptime_sec is a number
    if [[ ! "$uptime_sec" =~ ^[0-9]+$ ]]; then
        uptime_sec=0
    fi
    
    # Final validation of machine_type to prevent corrupted output
    if [[ -z "$machine_type" ]] || [[ "$machine_type" =~ [^[:print:]] ]] || [[ "$machine_type" =~ ^[[:space:]]*$ ]]; then
        # Log debug info before final fallback to Unknown
        machine_type="Unknown"
    fi
    
    # Escape JSON strings to prevent parsing errors
    escape_json() {
        echo "$1" | sed 's/\\/\\\\/g; s/"/\\"/g; s/\t/\\t/g; s/\r/\\r/g; s/\n/\\n/g'
    }
    
    # Escape all string variables that might contain special characters
    free_disk_space_escaped=$(escape_json "$free_disk_space")
    used_disk_percent_escaped=$(escape_json "$used_disk_percent")
    total_disk_gb_escaped=$(escape_json "$total_disk_gb")
    mem_usage_percent_escaped=$(escape_json "$mem_usage_percent")
    total_mem_gb_escaped=$(escape_json "$total_mem_gb")
    cpu_load_escaped=$(escape_json "$cpu_load")
    cpu_cores_escaped=$(escape_json "$cpu_cores")
    cpu_speed_escaped=$(escape_json "$cpu_speed")
    machine_type_escaped=$(escape_json "$machine_type")
    cpu_breakdown_escaped=$(escape_json "$cpu_breakdown")
    gpu_load_escaped=$(escape_json "$gpu_load")
    gpu_model_escaped=$(escape_json "$gpu_model")
    gpu_cores_escaped=$(escape_json "$gpu_cores")
    gpu_memory_escaped=$(escape_json "$gpu_memory")
    gpu_breakdown_escaped=$(escape_json "$gpu_breakdown")
    load_averages_escaped=$(escape_json "$load_averages")
    timezone_escaped=$(escape_json "$timezone")
    os_info_escaped=$(escape_json "$os_info")
    os_version_escaped=$(escape_json "$os_version")
    network_status_escaped=$(escape_json "$network_status")
    ip_addresses_escaped=$(escape_json "$ip_addresses")
    exception_summary_escaped=$(escape_json "$exception_summary")
    config_warning_escaped=$(escape_json "$config_warning")
    
    # Issue #127: surface reporting_warning_count alongside exception_count
    # so the dashboard can distinguish a healthy run with transient reporting
    # issues from a real work-failure.
    if [[ ! "${reporting_warning_count:-0}" =~ ^[0-9]+$ ]]; then
        reporting_warning_count=0
    fi

    # Issue #212: publish the Vibe Coder worker's own state when a worker is
    # installed on this host. A malformed block would poison the whole host
    # record, so it is validated here and dropped loudly rather than silently.
    local vibe_coder_json vibe_coder_field=""
    vibe_coder_json=$(collect_vibe_coder_state)
    if [ -n "$vibe_coder_json" ]; then
        if command -v jq >/dev/null 2>&1 && ! echo "$vibe_coder_json" | jq . >/dev/null 2>&1; then
            echo "WARNING: collect_vibe_coder_state produced invalid JSON — omitting vibe_coder from $HOSTNAME" >&2
        else
            vibe_coder_field=", \"vibe_coder\": $vibe_coder_json"
        fi
    fi

    echo "{\"uptime\": $uptime_sec, \"free_disk_space\": \"$free_disk_space_escaped\", \"used_disk_percent\": \"$used_disk_percent_escaped\", \"total_disk_gb\": \"$total_disk_gb_escaped\", \"mem_usage_percent\": \"$mem_usage_percent_escaped\", \"total_mem_gb\": \"$total_mem_gb_escaped\", \"cpu_load\": \"$cpu_load_escaped\", \"cpu_cores\": \"$cpu_cores_escaped\", \"cpu_model\": \"$cpu_speed_escaped\", \"machine_type\": \"$machine_type_escaped\", \"cpu_breakdown\": \"$cpu_breakdown_escaped\", \"gpu_load\": \"$gpu_load_escaped\", \"gpu_model\": \"$gpu_model_escaped\", \"gpu_cores\": \"$gpu_cores_escaped\", \"gpu_memory\": \"$gpu_memory_escaped\", \"gpu_breakdown\": \"$gpu_breakdown_escaped\", \"load_averages\": \"$load_averages_escaped\", \"timezone\": \"$timezone_escaped\", \"os_info\": \"$os_info_escaped\", \"os_version\": \"$os_version_escaped\", \"network_status\": \"$network_status_escaped\", \"ip_addresses\": \"$ip_addresses_escaped\", \"exception_count\": $exception_count, \"exception_summary\": \"$exception_summary_escaped\", \"reporting_warning_count\": $reporting_warning_count, \"config_warning\": \"$config_warning_escaped\"${vibe_coder_field}}"
}

# Function to scan log file for errors and return count
scan_log_errors() {
    local log_file="$HOME/logs/node.log"

    if [[ -n "${NODE_PID:-}" ]]; then
      log_file="${HOME}/logs/node-${NODE_PID}.log"
    fi

    # Initialize global variables
    exception_count=0
    exception_summary=""
    # Issue #127: count transient reporting-layer issues separately from
    # work-failures so the dashboard can distinguish a healthy run from
    # a healthy run with reporting hiccups.
    reporting_warning_count=0

    if [[ "${NODE_PID:-}" != no-current-run-log && -f "$log_file" ]]; then
        # Issue #61: Filter out [MemoryMonitor] lines — these are operational noise
        # (cache clearing warnings) that should not be flagged as errors.
        local filtered_log
        filtered_log=$(mktemp)
        grep -v '\[MemoryMonitor\]' "$log_file" > "$filtered_log" 2>/dev/null || true

        # Issue #127: [reporting-warning] lines are transient reporting hiccups
        # (e.g. failed-to-push a health update) and must NOT be treated as
        # work-failures. Count them regardless of which classifier path runs.
        reporting_warning_count=$(grep -c '\[reporting-warning\]' "$filtered_log" 2>/dev/null | tr -d ' \n' || echo "0")

        # Issue #127: prefer the authoritative [stage-failure-health] line
        # over noisy exit-code / "Task failed with status N" messages.
        # Format: [stage-failure-health] failures=N firstStage=S firstExitCode=C firstHitLine=L
        local stage_health_line
        stage_health_line=$(grep -m1 '\[stage-failure-health\]' "$filtered_log" 2>/dev/null || true)

        if [ -n "$stage_health_line" ]; then
            local failures first_stage first_exit first_line
            failures=$(echo "$stage_health_line" | sed -nE 's/.*failures=([0-9]+).*/\1/p')
            [ -z "$failures" ] && failures=0

            if [ "$failures" -eq 0 ]; then
                exception_count=0
                if [ "$reporting_warning_count" -gt 0 ]; then
                    exception_summary="No errors found (${reporting_warning_count} reporting warning(s))"
                else
                    exception_summary="No errors found"
                fi
            else
                exception_count="$failures"
                first_stage=$(echo "$stage_health_line" | sed -nE 's/.*firstStage=([^ ]+).*/\1/p')
                first_exit=$(echo "$stage_health_line" | sed -nE 's/.*firstExitCode=([^ ]+).*/\1/p')
                first_line=$(echo "$stage_health_line" | sed -nE 's/.*firstHitLine=([^ ]+).*/\1/p')
                exception_summary="${failures} stage failure(s) (first: ${first_stage:-unknown} exit=${first_exit:-?} line=${first_line:-?})"
            fi

            rm -f "$filtered_log"
            return 0
        fi

        # Legacy fall-back: no [stage-failure-health] line (logs predating
        # GRQ#2313). Continue with the original heuristic classifier.

        # Count actual exceptions by looking for error messages that precede stack traces
        # Each exception starts with an error message, followed by stack trace lines
        local stack_trace_exceptions
        stack_trace_exceptions=$(grep -B1 "^[[:space:]]\+at " "$filtered_log" | grep -v "^[[:space:]]\+at " | grep -v "^--$" | grep -cE "Exception|^Error:|MEMETIC" 2>/dev/null | tr -d ' \n' || echo "0")

        # Count other critical errors that should be flagged
        # Missing commands/tools (excluding aws which is only expected on Macs)
        # Focus on missing script files which indicate configuration issues
        # Exclude .cache/ paths — cache files may not exist after cleanup (normal concurrency)
        local missing_command_errors
        missing_command_errors=$(grep -E "line [0-9]+: .*: No such file or directory" "$filtered_log" | grep -cv '\.cache/' 2>/dev/null | tr -d ' \n' || echo "0")

        # Count warning emoji issues (⚠️)
        local warning_emoji_errors
        warning_emoji_errors=$(grep -c "⚠️" "$filtered_log" 2>/dev/null | tr -d ' \n' || echo "0")

        # Count failure emoji issues (❌)
        # Exclude "❌ Error N in <file>. Exiting." — these are normal task exit messages
        # from the GRQ application when a speculative optimisation task fails (expected behaviour)
        local failure_emoji_errors
        failure_emoji_errors=$(grep "❌" "$filtered_log" 2>/dev/null | grep -cv "❌ Error [0-9]" 2>/dev/null | tr -d ' \n' || echo "0")


        # Lock acquisition failures (removed - these are expected for daily tasks)
        local lock_failures=0

        # Permission/access errors
        local permission_errors
        permission_errors=$(grep -cE "Permission denied|access denied|EACCES" "$filtered_log" 2>/dev/null | tr -d ' \n' || echo "0")

        # Network/connection errors (removed - too unreliable, causing false positives)
        local network_errors=0

        # Count all Deno crashes with C stack traces (includes out of memory, segfaults, etc.)
        local deno_crashes
        deno_crashes=$(grep -c "==== C stack trace" "$filtered_log" 2>/dev/null | tr -d ' \n' || echo "0")

        # Clean up filtered log
        rm -f "$filtered_log"
        
        # Sum all error types
        exception_count=$((stack_trace_exceptions + missing_command_errors + warning_emoji_errors + failure_emoji_errors + lock_failures + permission_errors + network_errors + deno_crashes))
        
        # If we found exceptions, get more details
        if [ "$exception_count" -gt 0 ]; then
            # Build detailed error summary
            local error_details=""
            if [ "$stack_trace_exceptions" -gt 0 ]; then
                error_details="${error_details}${stack_trace_exceptions} stack traces"
            fi
            if [ "$missing_command_errors" -gt 0 ]; then
                if [ -n "$error_details" ]; then error_details="${error_details}, "; fi
                error_details="${error_details}${missing_command_errors} missing commands"
            fi
            if [ "$warning_emoji_errors" -gt 0 ]; then
                if [ -n "$error_details" ]; then error_details="${error_details}, "; fi
                error_details="${error_details}${warning_emoji_errors} warning issues"
            fi
            if [ "$failure_emoji_errors" -gt 0 ]; then
                if [ -n "$error_details" ]; then error_details="${error_details}, "; fi
                error_details="${error_details}${failure_emoji_errors} failure issues"
            fi
            if [ "$lock_failures" -gt 0 ]; then
                if [ -n "$error_details" ]; then error_details="${error_details}, "; fi
                error_details="${error_details}${lock_failures} lock failures"
            fi
            if [ "$permission_errors" -gt 0 ]; then
                if [ -n "$error_details" ]; then error_details="${error_details}, "; fi
                error_details="${error_details}${permission_errors} permission errors"
            fi
            if [ "$deno_crashes" -gt 0 ]; then
                if [ -n "$error_details" ]; then error_details="${error_details}, "; fi
                error_details="${error_details}${deno_crashes} Deno crashes"
            fi
            exception_summary="${exception_count} errors found (${error_details})"
        else
            exception_summary="No errors found"
        fi
    else
        exception_summary="No log file found"
    fi
}

# --- BEGIN health-document writer (extracted by tests/health-harness.sh) ---
# Everything between these two markers is lifted verbatim into the test harness,
# so the tests drive the real code. Move a function out of the block and it
# stops being exercised — keep the markers around the whole writer.

# Read a value recorded for this user (Issue #213).
#
# This host's own document is authoritative. The fleet-wide file is consulted
# only as a fallback, for a host whose first per-host write has not happened
# yet — that is what keeps the heartbeat cadence stable across the migration
# instead of forcing an update on every run.
read_recorded_user_field() {
    local field="$1"
    local host_file value=""
    host_file="$(host_status_file)"

    if [ -f "$host_file" ]; then
        if ! value=$(jq -r --arg user "$USER_KEY" --arg field "$field" \
            '.users[$user][$field] // empty' "$host_file" 2>/dev/null); then
            echo "WARNING: could not read $field from $host_file — treating it as unrecorded" >&2
            value=""
        fi
    fi
    if [ -z "$value" ] && [ -f "$JSON_FILE" ]; then
        if ! value=$(jq -r --arg host "$HOSTNAME" --arg user "$USER_KEY" --arg field "$field" \
            '.[$host].users[$user][$field] // empty' "$JSON_FILE" 2>/dev/null); then
            echo "WARNING: could not read $field from $JSON_FILE — treating it as unrecorded" >&2
            value=""
        fi
    fi
    printf '%s' "$value"
}

# Function to check if we need to update
should_update() {
    if [ ! -f "$(host_status_file)" ] && [ ! -f "$JSON_FILE" ]; then
        return 0  # Nothing recorded anywhere yet, need to create
    fi

    if ! command -v jq >/dev/null 2>&1; then
        echo "Error: jq is required but not found. Please install jq to continue."
        echo "Installation:"
        echo "  macOS: brew install jq"
        echo "  Ubuntu/Debian: sudo apt-get install jq"
        echo "  Amazon Linux: sudo yum install jq"
        exit 1
    fi
    
    # If force update is requested, always update
    if [ "$FORCE_UPDATE" = true ]; then
        echo "Force update requested - updating regardless of last heartbeat time"
        return 0
    fi
    
    # If there are exceptions in the log, update regardless of heartbeat
    scan_log_errors
    if [ "$exception_count" -gt 0 ]; then
        echo "Exceptions detected ($exception_count) - updating regardless of last heartbeat time"
        return 0
    fi

    # Multi-user hosts: use the per-user heartbeat for update cadence.
    # If this user is not present yet, we MUST update now to create their entry
    # (otherwise a recently updated host heartbeat could mask a stuck/missing user).
    local last_user_heartbeat
    last_user_heartbeat=$(read_recorded_user_field "heart_beat_ts")
    if [[ -z "$last_user_heartbeat" ]] || [[ "$last_user_heartbeat" == "null" ]]; then
        echo "User '$USER_KEY' not recorded for $HOSTNAME yet - updating to record per-user heartbeat"
        return 0
    fi

    # If the user's recorded script version doesn't match current VERSION, update immediately.
    # (Keeps users in sync when code changes roll out.)
    local recorded_user_version
    recorded_user_version=$(read_recorded_user_field "version")
    if [ "$recorded_user_version" != "$VERSION" ]; then
        echo "Version mismatch for $HOSTNAME/$USER_KEY (found '$recorded_user_version', current '$VERSION') - updating"
        return 0
    fi

    # A clean run after a recorded failure must reach the dashboard now: waiting
    # for the heartbeat threshold leaves a recovered user shown as failing.
    local recorded_exceptions
    recorded_exceptions=$(read_recorded_user_field "exception_count")
    if [ "${recorded_exceptions:-0}" != "0" ]; then
        echo "Recovered from $recorded_exceptions recorded exception(s) - updating regardless of last heartbeat time"
        return 0
    fi

    local hours_since_last=$(( (CURRENT_TS - last_user_heartbeat) / 3600 ))
    if [ $hours_since_last -ge $HEARTBEAT_THRESHOLD_HOURS ]; then
        return 0  # Need to update
    else
        return 1  # No update needed
    fi
}

# Function to update JSON file
#
# Issue #213: a heartbeat writes this host's own ~2 KB document,
# docs/host-status/<HOST>.json, instead of rewriting the ~34 KB fleet-wide
# docs/index.json to change a few fields. The fleet-wide file is never written
# here — it is only read, to seed this host's first per-host document.
update_json() {
    local system_info
    system_info=$(get_system_info)

    local host_file host_base backup_file seed
    host_file="$(host_status_file)"
    host_base="$(basename "$host_file")"
    mkdir -p "$(dirname "$host_file")" "$HEALTH_STATE_DIR"
    backup_file="${HEALTH_STATE_DIR}/${host_base}.bak"
    local tmp_file="${HEALTH_STATE_DIR}/${host_base}.tmp"

    # Issue #65: never update on top of a corrupted document. Keep the
    # corrupted copy for diagnosis — outside docs/, so it is never committed —
    # and rebuild from the migration seed.
    #
    # `jq .` is not the test to use here: zero inputs is not an error, so an
    # empty file passes it, seeds an empty document and turns every later
    # heartbeat into a silent no-op. Require a JSON object instead.
    if [ -f "$host_file" ] && ! jq -e 'type == "object"' "$host_file" > /dev/null 2>&1; then
        echo "WARNING: $host_file is corrupted or invalid JSON — recovering" >&2
        # One copy, overwritten each time, so repeated corruption cannot fill
        # the disk. It lives outside docs/, so it is never committed.
        cp "$host_file" "${HEALTH_STATE_DIR}/${host_base}.corrupted"
        rm -f "$host_file"
    fi

    # Two hostnames can sanitise to the same filename (host_slug drops
    # characters), and the loser would silently overwrite the winner's
    # heartbeat. Refuse rather than publish one host's data under another's.
    if [ -f "$host_file" ]; then
        local recorded_host
        recorded_host=$(jq -r '.host // empty' "$host_file" 2>/dev/null || printf '')
        if [ -n "$recorded_host" ] && [ "$recorded_host" != "$HOSTNAME" ]; then
            echo "ERROR: $host_file already belongs to '$recorded_host', but '$HOSTNAME' maps to the same filename — refusing to overwrite it" >&2
            return 1
        fi
    fi

    if [ -f "$host_file" ]; then
        cp "$host_file" "$backup_file"
        seed=$(cat "$host_file")
    else
        seed=$(seed_host_status)
    fi

    if printf '%s' "$seed" | jq --arg host "$HOSTNAME" \
       --arg user "$USER_KEY" \
       --arg ts "$CURRENT_TS" \
       --arg version "$VERSION" \
       --arg user_stale_hours "$USER_STALE_HOURS" \
       --argjson info "$system_info" \
       '
       # Host-level info (shared machine info), preserving manual fields like
       # location/emoji that are only ever edited by hand.
       (. + $info)
       | .host = $host
       | .user_stale_hours = ($user_stale_hours | tonumber)
       # Ensure users map exists and update this user entry
       | .users = (.users // {})
       | .users[$user] = ((.users[$user] // {})
           + ($info | {exception_count, exception_summary, reporting_warning_count, config_warning})
           | .heart_beat_ts = ($ts | tonumber)
           | .version = $version)
       # Aggregate across users so dashboard can flag a stuck user
       | .user_count = (.users | length)
       | .worst_user_heart_beat_ts = ([.users[]? | (.heart_beat_ts // 0)] | min // 0)
       | .best_user_heart_beat_ts  = ([.users[]? | (.heart_beat_ts // 0)] | max // 0)
       | .heart_beat_ts = (.best_user_heart_beat_ts // ($ts | tonumber))
       | .version = $version
       | .exception_count = ([.users[]? | (.exception_count // 0)] | add // 0)
       | .reporting_warning_count = ([.users[]? | (.reporting_warning_count // 0)] | add // 0)
       | .exception_summary =
           (if (.exception_count // 0) > 0 then
               ( .users
                 | to_entries
                 | map(select((.value.exception_count // 0) > 0) | "\(.key): \(.value.exception_summary // empty)")
                 | join("; ")
               ) as $details
               | "\(.exception_count) errors across \(.user_count) user(s)" + (if ($details | length) > 0 then " (" + $details + ")" else "" end)
            else
               "No errors found"
            end)
       ' > "$tmp_file"; then
        mv "$tmp_file" "$host_file" || return 1
    else
        # The heartbeat did not record anything. Restore the last good document
        # and fail: a stale document must never be committed as a fresh one.
        echo "ERROR: jq update failed — restoring from backup, no heartbeat recorded" >&2
        rm -f "$tmp_file"
        if [ -f "$backup_file" ]; then
            cp "$backup_file" "$host_file"
        fi
        return 1
    fi

    # Issue #65: Post-write validation — ensure we never leave a corrupted file.
    # Same reasoning as the pre-check: an empty file is not valid JSON here.
    if [ ! -f "$host_file" ] || ! jq -e 'type == "object"' "$host_file" > /dev/null 2>&1; then
        echo "ERROR: Post-write validation failed — $host_file is invalid" >&2
        if [ -f "$backup_file" ]; then
            echo "Restoring from backup" >&2
            cp "$backup_file" "$host_file"
        fi
        return 1
    fi

    update_host_manifest || return 1

    echo "Updated health information for $HOSTNAME"
}

# Filename-safe form of a hostname (Issue #213).
#
# The hostname comes from `uname -n`, so it is machine-supplied input that now
# names a file under docs/host-status/ — sanitise it to a bare, visible
# filename component that cannot climb out of that directory.
#
# The result must satisfy the dashboard's manifest validator
# (SAFE_HOST_NAME in docs/host-status.js): it starts with an alphanumeric
# character and is at most 64 characters long. A name this function can emit
# but the dashboard would reject is a host that silently disappears.
# LC_ALL=C on every tr: under a UTF-8 locale [:alnum:] matches accented letters,
# which would survive into a filename the dashboard's validator then rejects.
host_slug() {
    local slug
    slug="$(printf '%s' "${1:-}" | LC_ALL=C tr ' ' '_' | LC_ALL=C tr -cd '[:alnum:]._-')"
    slug="${slug//../_}"
    # Drop leading characters until the name starts with an alphanumeric one.
    while [ -n "$slug" ] && [ -z "$(printf '%s' "${slug%"${slug#?}"}" | LC_ALL=C tr -cd '[:alnum:]')" ]; do
        slug="${slug#?}"
    done
    if [ -z "$slug" ]; then
        slug="unknown"
    fi
    printf '%s' "${slug:0:64}"
}

# Path of this host's status document (Issue #213).
host_status_file() {
    printf '%s/%s.json' "$HOST_STATUS_DIR" "$(host_slug "$HOSTNAME")"
}

# Resolve the seed for this host's first per-host document (Issue #213).
#
# The fleet-wide docs/index.json holds hand-curated fields (location, emoji)
# and the heartbeats of users who have not run the new script yet, so the first
# per-host write inherits that entry instead of starting empty.
seed_host_status() {
    if [ -f "$JSON_FILE" ] && jq -e --arg host "$HOSTNAME" 'has($host)' "$JSON_FILE" > /dev/null 2>&1; then
        echo "Seeding $(host_status_file) from the $JSON_FILE entry for $HOSTNAME" >&2
        jq --arg host "$HOSTNAME" '.[$host]' "$JSON_FILE"
        return 0
    fi
    printf '%s' '{}'
}

# Rewrite the per-host manifest when the host list changed (Issue #213).
#
# The manifest is how the dashboard discovers the documents. It is derived from
# the directory, so a document removed by hand disappears from it, and it is
# only written when its contents actually change — an ordinary heartbeat must
# not add a second changed file to the commit.
update_host_manifest() {
    local manifest="${HOST_STATUS_DIR}/index.json"
    local names=()
    local file base rendered

    for file in "${HOST_STATUS_DIR}"/*.json; do
        [ -f "$file" ] || continue
        base="$(basename "$file" .json)"
        [ "$base" = "index" ] && continue
        names+=("$base")
    done

    if [ ${#names[@]} -eq 0 ]; then
        # Unreachable unless this host's own document failed to appear, so the
        # heartbeat is broken: say so and fail rather than write an empty
        # manifest that would empty the dashboard.
        echo "ERROR: no host documents found in ${HOST_STATUS_DIR} — the heartbeat wrote nothing" >&2
        return 1
    fi

    # Checked, not assumed: this function is called as `update_host_manifest ||
    # return 1`, which disables errexit for the whole call, so a failing jq here
    # would otherwise render an empty manifest and report success.
    if ! rendered=$(printf '%s\n' "${names[@]}" | LC_ALL=C sort | jq -R . | jq -s '{hosts: .}'); then
        echo "ERROR: could not render ${manifest} — leaving the existing manifest alone" >&2
        return 1
    fi
    if ! printf '%s' "$rendered" | jq -e '(.hosts | type == "array") and (.hosts | length > 0)' > /dev/null 2>&1; then
        echo "ERROR: refusing to write an empty host list to ${manifest}" >&2
        return 1
    fi

    if [ -f "$manifest" ] && [ "$(cat "$manifest")" = "$rendered" ]; then
        return 0  # Unchanged — do not touch the file, so nothing is committed
    fi

    # Written through a temporary file: a half-written manifest is a dashboard
    # that lists no hosts.
    local manifest_tmp="${HEALTH_STATE_DIR}/host-manifest.tmp"
    mkdir -p "$HEALTH_STATE_DIR"
    printf '%s\n' "$rendered" > "$manifest_tmp"
    mv "$manifest_tmp" "$manifest"
}

# Publishes this user's host log tail with a source-time header (Issue #221).
# The library picks node-<NODE_PID>.log or node.log and never substitutes one
# for the other, and refuses a source last written more than seven days ago.
publish_user_log() {
    if ! declare -F grq_publish_host_log >/dev/null 2>&1; then
        echo "Warning: helpers/log-retention.sh missing — log not published" >&2
        return 1
    fi
    grq_publish_host_log "${HOME}/logs" "${NODE_PID:-}" "docs/${HOSTNAME}/node-${USER_SLUG}.log" "$CURRENT_TS"
}

# Removes expired published logs, at most once a day (Issue #221). Runs for
# every host and task, not only this host's own log.
run_daily_log_prune() {
    if ! declare -F grq_run_daily_log_prune >/dev/null 2>&1; then
        echo "Warning: helpers/log-retention.sh missing — daily log prune skipped" >&2
        return 1
    fi
    grq_run_daily_log_prune "$BASE_DIR" "${HEALTH_STATE_DIR}/log-prune-ts" "$CURRENT_TS" "$NO_GIT"
}
# --- END health-document writer ---

# Regenerate this user's heartbeat on top of the remote after the push retry's
# rebase conflicted (Issue #246), as helpers/repos.sh does for repos.json.
# Re-running the writer on the remote's document keeps the other users' entries.
# Every unpushed local commit on the branch is dropped, as grq_recover_to_remote
# already does when the push fails, so they are listed in the output.
# Returns 1 when there is no new heartbeat commit to push.
# Usage: reapply_heartbeat <branch> <commit message>
reapply_heartbeat() {
    local branch="$1" commit_msg="$2" dropped
    # A conflicted rebase leaves the branch ref on the commits being dropped.
    dropped=$(git log --oneline "origin/${branch}..${branch}" 2>/dev/null) || dropped="(could not list them)"
    if ! grq_reset_branch_to_remote "$branch"; then
        echo "Warning: could not return the clone to ${branch} at origin/${branch}" >&2
        return 1
    fi
    echo "Info: rebase conflicted; reset to origin/${branch}, dropping local commit(s):"
    printf '%s\n' "$dropped" | sed 's/^/  /'

    update_json || return 1
    publish_user_log || echo "Warning: log not published for ${USER_SLUG} (see above)" >&2
    git add docs/ || return 1
    git commit -m "$commit_msg" || return 1
    echo "Info: re-applied this host's heartbeat onto origin/${branch}"
}

# Function to commit and push changes
#
# Issue #117: Push uses exponential backoff (default 1s, 4s, 16s) and wraps
# every git call in a 120s timeout to handle slow networks. GitHub
# rate-limit responses (429 / "rate limit" / abuse detection) trigger a
# sleep until the rate-limit reset window (probed via `gh api rate_limit`
# when available) before the next attempt. When all retries are exhausted
# we surface the actual stderr, reset the local clone to origin/<branch>
# + clean -fd (so the next service update does not commit on top of a
# stale unpushed commit, which would falsely mark the previous service as
# alive), and return non-zero so the failure itself is observable.
#
# Issue #246: when a retry's pull --rebase conflicts (two users on one host
# share docs/host-status/<HOST>.json), the conflicted rebase is abandoned
# rather than left behind, and this user's heartbeat is regenerated on top of
# origin/<branch> (reapply_heartbeat) and pushed. If that regeneration fails,
# the retries stop and the function returns non-zero without pushing.
commit_and_push() {
    if [ ! -d ".git" ]; then
        echo "Not a git repository, skipping commit/push"
        exit 1
    fi

    git add docs/
    # Cross-platform date formatting
    if [[ "$OSTYPE" == "darwin"* ]]; then
        # macOS - use -r flag
        commit_date=$(date -r "$CURRENT_TS" 2>/dev/null || date)
    else
        # Linux - use @timestamp format
        commit_date=$(date -d "@$CURRENT_TS" 2>/dev/null || date)
    fi
    local commit_msg="Update health status for $HOSTNAME at $commit_date"
    git commit -m "$commit_msg" 2>/dev/null || true

    # Backoff defaults from helpers/git-retry.sh
    # (Issue #125: 1s, 4s, 16s, 30s, 60s over 5 attempts).
    local backoff_raw
    backoff_raw=$(grq_backoff_delays 2>/dev/null || echo "1 4 16 30 60")
    # shellcheck disable=SC2206
    local backoff_delays=( $backoff_raw )
    local max_retries
    max_retries=$(grq_max_push_attempts 2>/dev/null || echo 5)
    local failure_reason="Push failed after ${max_retries} attempts"

    local push_succeeded=false
    local last_push_stderr=""
    local push_stderr_file
    push_stderr_file=$(mktemp 2>/dev/null || echo "/tmp/run_push_stderr.$$")
    local current_branch
    current_branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "")

    local attempt
    for attempt in $(seq 1 "$max_retries"); do
        : > "$push_stderr_file"
        if grq_run_git push 2>"$push_stderr_file"; then
            echo "Changes pushed to remote repository"
            push_succeeded=true
            break
        fi
        last_push_stderr=$(cat "$push_stderr_file" 2>/dev/null || echo "")

        local idx=$((attempt - 1))
        # bash 3.2 errors on ${arr[-1]} under `set -u`; resolve the last
        # index explicitly so test overrides with fewer entries than the
        # attempt count still work.
        local last_idx=$(( ${#backoff_delays[@]} - 1 ))
        local backoff_secs="${backoff_delays[$idx]:-${backoff_delays[$last_idx]}}"
        local sleep_secs="$backoff_secs"

        if echo "$last_push_stderr" | grq_is_rate_limit_error; then
            sleep_secs=$(grq_rate_limit_sleep_secs "$backoff_secs")
            echo "Warning: GitHub rate limit detected (attempt ${attempt}/${max_retries}); sleeping ${sleep_secs}s before retry"
        fi

        if [ "$attempt" -lt "$max_retries" ]; then
            if printf '%s\n' "$last_push_stderr" | grq_is_non_fast_forward_error; then
                # Expected on the shared health branch: another host pushed
                # concurrently, so our push was a non-fast-forward rejection.
                # This is routine and self-recovers via pull --rebase, so log
                # it at info level WITHOUT echoing the raw git stderr (which
                # carries alarming `error:`/`! [rejected]` lines). Issue #2754.
                echo "Info: remote advanced — concurrent push detected (attempt ${attempt}/${max_retries}); syncing via pull --rebase before retry"
            else
                echo "Push failed (attempt ${attempt}/${max_retries}), retrying after pull --rebase: ${last_push_stderr}"
            fi
            # Try a fetch + pull --rebase to recover from a non-fast-forward
            # before the next attempt. Failures here are non-fatal — we will
            # still retry the push — except a rebase conflict, handled below
            # (Issue #246).
            if [ -n "$current_branch" ] && [ "$current_branch" != "HEAD" ]; then
                grq_run_git fetch --quiet origin "$current_branch" 2>/dev/null || true
            fi
            if ! grq_run_git pull --rebase --autostash 2>/dev/null && grq_rebase_in_progress; then
                # Issue #246: never leave the conflicted rebase behind. Stop if
                # there is nothing to push: an up-to-date push would report success.
                if ! reapply_heartbeat "$current_branch" "$commit_msg"; then
                    failure_reason="Heartbeat could not be regenerated after a rebase conflict"
                    break
                fi
            fi
            sleep "$sleep_secs"
        fi
    done

    rm -f "$push_stderr_file" 2>/dev/null || true

    if [ "$push_succeeded" = true ]; then
        return 0
    fi

    echo "ERROR: ${failure_reason}"
    if [ -n "$last_push_stderr" ]; then
        echo "Last git push stderr:"
        echo "$last_push_stderr" | sed 's/^/  /'
    fi
    echo "Branch status (git status --porcelain=v2 --branch):"
    git status --porcelain=v2 --branch 2>&1 | sed 's/^/  /' || true

    # Reset the local clone to origin so the next service update does not
    # commit on top of the stale unpushed commit (which would falsely mark
    # the previous service as alive).
    if grq_recover_to_remote "$current_branch" 2>/dev/null; then
        echo "Info: reset local clone to origin/${current_branch} and cleaned working tree"
    else
        echo "Warning: failed to reset local clone to origin/${current_branch}"
    fi

    return 1
}

# Main execution
main() {
    # Issue #221: the prune runs on every invocation's daily slot, whether or not
    # this host's heartbeat is due. It removes every host's and task's expired
    # logs, so a dormant host or a task that stopped failing is still cleaned up.
    run_daily_log_prune || echo "Warning: daily log prune did not complete; the next run retries it" >&2
    if should_update; then
        echo "Updating health information..."
        if [ "$NO_GIT" = false ]; then
            git pull --rebase
        fi
        update_json
        # Issue #63/#211: only the per-user log tail is published (e.g. node-score.log).
        publish_user_log || echo "Warning: log not published for ${USER_SLUG} (see above)" >&2
        if [ "$NO_GIT" = false ]; then
            commit_and_push
        fi
    else
        exit 0
    fi
}

# Run main function
main "$@" 
