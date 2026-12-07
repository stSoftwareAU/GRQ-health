#!/bin/bash
# Log retention helpers (Issue #221). Sourced by run.sh and the daily prune job.
#
# Every published health log is deleted seven days after its SOURCE was last
# written. The age is measured in UTC from genuine source timestamps:
#   - a published host log (docs/<HOST>/node-<pid>.log) carries a one-line
#     header recording the modification time of the source log on the host;
#   - a task log (docs/logs/<slug>/<name>.log) carries its write time in its
#     name (<YYYYMMDD>-<HHMMSS>[-N].log, UTC);
#   - a log with neither (written before the header existed) falls back to the
#     committer time of the last commit that changed it.
# The file's own filesystem mtime is never used as a source age. A checkout
# resets it, so it says nothing about when the source was written.
#
# Header line (first line of a published host log):
#   [grq-log source_ts=<epoch> source_utc=<YYYY-MM-DDTHH:MM:SSZ> source=<name>]
#
# Exposes:
#   GRQ_LOG_RETENTION_SECS       — 604800 (seven days), the one retention rule.
#                                  Twin of LOG_RETENTION_SECONDS in
#                                  docs/log-retention.js; tests/test-log-viewer-retention.sh
#                                  fails when they disagree.
#   GRQ_LOG_PRUNE_INTERVAL_SECS  — 86400 (the prune runs at most once a day).
#   grq_log_retention_secs       — echoes the retention period in seconds.
#   grq_log_is_expired           — grq_log_is_expired <ts> <now>
#                                  0 = expired (age > 604800), 1 = kept (age <= 604800,
#                                  including a ts in the future), 2 = bad argument.
#   grq_file_mtime               — grq_file_mtime <path>: echoes the modification epoch
#                                  (GNU stat, then BSD stat); 1 when unreadable.
#   grq_utc_to_epoch             — grq_utc_to_epoch <Y> <M> <D> <h> <m> <s>: UTC epoch by
#                                  pure arithmetic; 1 when the date or time is invalid.
#   grq_epoch_to_utc_stamp       — grq_epoch_to_utc_stamp <epoch>: echoes YYYYMMDD-HHMMSS (UTC).
#   grq_epoch_to_utc_iso         — grq_epoch_to_utc_iso <epoch>: echoes YYYY-MM-DDTHH:MM:SSZ (UTC).
#   grq_failure_log_name_ts      — grq_failure_log_name_ts <basename>: epoch of a
#                                  <YYYYMMDD>-<HHMMSS>[-N].log name; 1 otherwise.
#   grq_log_header_line          — grq_log_header_line <source_ts> <source_name>: echoes the header.
#   grq_log_header_ts            — grq_log_header_ts <file>: echoes the source_ts from a published
#                                  log's first line; 1 when there is no header.
#   grq_publish_host_log         — grq_publish_host_log <log_dir> <node_pid> <dest> <now>: publishes
#                                  the host log tail with a source-time header.
#                                  0 published, 1 failed, 2 no local log, 3 expired.
#   grq_legacy_log_ts            — grq_legacy_log_ts <repo_root> <relpath>: committer epoch of the
#                                  last commit that changed the path; 1 when unknown (not a git
#                                  repo, no commit, or a shallow boundary commit).
#   grq_log_source_ts            — grq_log_source_ts <repo_root> <relpath>: when the log's source
#                                  was written (header, name or legacy); 1 when unknown.
#   grq_clear_dead_log_refs      — grq_clear_dead_log_refs <repo_root>: removes references to log
#                                  files that no longer exist from the status JSON files.
#   grq_prune_expired_logs       — grq_prune_expired_logs <repo_root> <now>: deletes expired
#                                  published logs in the working tree, then clears dead refs.
#   grq_log_prune_due            — grq_log_prune_due <stamp_file> <now>: 0 when a prune is due.
#   grq_log_prune_record         — grq_log_prune_record <stamp_file> <now>: records a prune time.
#   grq_prune_logs_and_push      — grq_prune_logs_and_push <repo_root> <now> [max_attempts]:
#                                  race-safe prune, committed and pushed to origin.
#   grq_run_daily_log_prune      — grq_run_daily_log_prune <repo_root> <stamp_file> <now> <no_git>:
#                                  runs the prune at most once a day.
#
# The library never calls exit and does not rely on set -e: every function
# returns an explicit status.

GRQ_LOG_RETENTION_SECS=604800
GRQ_LOG_PRUNE_INTERVAL_SECS=86400

if ! declare -F grq_copy_log_tail >/dev/null 2>&1; then
    _grq_retention_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    if [ -f "$_grq_retention_dir/log-tail.sh" ]; then
        # shellcheck disable=SC1090,SC1091
        . "$_grq_retention_dir/log-tail.sh"
    fi
fi

# jq filters used by grq_clear_dead_log_refs. Each candidate filter emits one
# compact [key, value] pair per entry that has a log reference; each rewrite
# filter deletes the reference of the keys passed in as $dead. The $ names are
# jq variables, so the single quotes are intended.
# shellcheck disable=SC2016
_GRQ_REPOS_CANDIDATES='(.repos // []) | select(type == "array") | to_entries[] | select(.value | type == "object" and has("last_failure_log")) | [.key, .value.last_failure_log]'
# shellcheck disable=SC2016
_GRQ_REPOS_REWRITE='reduce $dead[] as $i (.; del(.repos[$i].last_failure_log))'
_GRQ_HOSTS_CANDIDATES='select(type == "object" and has("last_failure_log")) | [null, .last_failure_log]'
# shellcheck disable=SC2016
_GRQ_HOSTS_REWRITE='if ($dead | length) > 0 then del(.last_failure_log) else . end'
_GRQ_FEEDS_CANDIDATES='(.feeds // {}) | select(type == "object") | to_entries[] | select(.value | type == "object" and has("log")) | [.key, .value.log]'
# shellcheck disable=SC2016
_GRQ_FEEDS_REWRITE='reduce $dead[] as $n (.; del(.feeds[$n].log))'

# True when the argument is a non-empty string of decimal digits.
_grq_is_uint() {
    case "${1:-}" in
        ''|*[!0-9]*) return 1 ;;
    esac
    return 0
}

grq_log_retention_secs() {
    echo "$GRQ_LOG_RETENTION_SECS"
}

grq_log_is_expired() {
    local ts="${1:-}" now="${2:-}" age
    if ! _grq_is_uint "$ts"; then return 2; fi
    if ! _grq_is_uint "$now"; then return 2; fi
    age=$((10#$now - 10#$ts))
    if [ "$age" -gt "$GRQ_LOG_RETENTION_SECS" ]; then
        return 0
    fi
    return 1
}

grq_file_mtime() {
    local path="${1:-}" m=""
    # GNU stat first. BSD stat rejects -c, and GNU stat -f prints filesystem
    # details that are not a bare number, so the all-digit check settles it.
    m=$(stat -c %Y "$path" 2>/dev/null) || m=""
    if ! _grq_is_uint "$m"; then
        m=$(stat -f %m "$path" 2>/dev/null) || m=""
    fi
    if _grq_is_uint "$m"; then
        echo "$m"
        return 0
    fi
    return 1
}

grq_utc_to_epoch() {
    local year="${1:-}" month="${2:-}" day="${3:-}"
    local hour="${4:-}" minute="${5:-}" second="${6:-}"
    local v dim y era yoe mp doy doe days
    for v in "$year" "$month" "$day" "$hour" "$minute" "$second"; do
        if ! _grq_is_uint "$v"; then return 1; fi
    done
    # 10# forces decimal, so "08" and "09" are not read as octal.
    year=$((10#$year))
    month=$((10#$month))
    day=$((10#$day))
    hour=$((10#$hour))
    minute=$((10#$minute))
    second=$((10#$second))
    if [ "$month" -lt 1 ] || [ "$month" -gt 12 ]; then return 1; fi
    case "$month" in
        1|3|5|7|8|10|12) dim=31 ;;
        4|6|9|11) dim=30 ;;
        *)
            if { [ $((year % 4)) -eq 0 ] && [ $((year % 100)) -ne 0 ]; } || [ $((year % 400)) -eq 0 ]; then
                dim=29
            else
                dim=28
            fi
            ;;
    esac
    if [ "$day" -lt 1 ] || [ "$day" -gt "$dim" ]; then return 1; fi
    if [ "$hour" -gt 23 ] || [ "$minute" -gt 59 ] || [ "$second" -gt 59 ]; then return 1; fi

    # Howard Hinnant's days_from_civil. Floor division keeps years before 0 right.
    y=$year
    if [ "$month" -le 2 ]; then y=$((y - 1)); fi
    if [ "$y" -ge 0 ]; then
        era=$((y / 400))
    else
        era=$(((y - 399) / 400))
    fi
    yoe=$((y - era * 400))
    if [ "$month" -gt 2 ]; then
        mp=$((month - 3))
    else
        mp=$((month + 9))
    fi
    doy=$(((153 * mp + 2) / 5 + day - 1))
    doe=$((yoe * 365 + yoe / 4 - yoe / 100 + doy))
    days=$((era * 146097 + doe - 719468))
    echo $((days * 86400 + hour * 3600 + minute * 60 + second))
}

# Echoes "Y MO D H MI S" (UTC) for an epoch. Hinnant's civil_from_days.
_grq_civil_fields() {
    local epoch="${1:-}" z secs era doe yoe doy mp y mo d h mi s
    z=$((10#$epoch / 86400))
    secs=$((10#$epoch % 86400))
    h=$((secs / 3600))
    mi=$(((secs % 3600) / 60))
    s=$((secs % 60))
    z=$((z + 719468))
    era=$((z / 146097))
    doe=$((z - era * 146097))
    yoe=$(((doe - doe / 1460 + doe / 36524 - doe / 146096) / 365))
    doy=$((doe - (365 * yoe + yoe / 4 - yoe / 100)))
    mp=$(((5 * doy + 2) / 153))
    d=$((doy - (153 * mp + 2) / 5 + 1))
    if [ "$mp" -lt 10 ]; then
        mo=$((mp + 3))
    else
        mo=$((mp - 9))
    fi
    y=$((yoe + era * 400))
    if [ "$mo" -le 2 ]; then y=$((y + 1)); fi
    echo "$y $mo $d $h $mi $s"
}

grq_epoch_to_utc_stamp() {
    local epoch="${1:-}" fields y mo d h mi s
    if ! _grq_is_uint "$epoch"; then return 1; fi
    fields=$(_grq_civil_fields "$epoch") || return 1
    read -r y mo d h mi s <<< "$fields"
    printf '%04d%02d%02d-%02d%02d%02d\n' "$y" "$mo" "$d" "$h" "$mi" "$s"
}

grq_epoch_to_utc_iso() {
    local epoch="${1:-}" fields y mo d h mi s
    if ! _grq_is_uint "$epoch"; then return 1; fi
    fields=$(_grq_civil_fields "$epoch") || return 1
    read -r y mo d h mi s <<< "$fields"
    printf '%04d-%02d-%02dT%02d:%02d:%02dZ\n' "$y" "$mo" "$d" "$h" "$mi" "$s"
}

grq_failure_log_name_ts() {
    local name="${1:-}"
    local re='^([0-9]{4})([0-9]{2})([0-9]{2})-([0-9]{2})([0-9]{2})([0-9]{2})(-[0-9]+)?\.log$'
    if ! [[ "$name" =~ $re ]]; then
        return 1
    fi
    grq_utc_to_epoch "${BASH_REMATCH[1]}" "${BASH_REMATCH[2]}" "${BASH_REMATCH[3]}" \
        "${BASH_REMATCH[4]}" "${BASH_REMATCH[5]}" "${BASH_REMATCH[6]}"
}

grq_log_header_line() {
    local ts="${1:-}" name="${2:-}" iso clean
    if ! iso=$(grq_epoch_to_utc_iso "$ts"); then return 1; fi
    clean=$(printf '%s' "$name" | tr -cd 'A-Za-z0-9._-')
    printf '[grq-log source_ts=%s source_utc=%s source=%s]\n' "$ts" "$iso" "$clean"
}

grq_log_header_ts() {
    local file="${1:-}" first="" re='^\[grq-log source_ts=([0-9]{1,12})[] ]'
    if [ ! -f "$file" ]; then return 1; fi
    IFS= read -r first < "$file" || true
    if [[ "$first" =~ $re ]]; then
        echo "${BASH_REMATCH[1]}"
        return 0
    fi
    return 1
}

# Removes a stale published log: one with no header, or one whose header ts is
# expired. A fresh header means another, newer run published it, so it is kept.
_grq_drop_stale_dest() {
    local dest="${1:-}" now="${2:-}" dest_ts=""
    if [ ! -f "$dest" ]; then
        return 0
    fi
    dest_ts=$(grq_log_header_ts "$dest") || dest_ts=""
    if [ -z "$dest_ts" ] || grq_log_is_expired "$dest_ts" "$now"; then
        if rm -f "$dest"; then
            echo "Removed stale published log $dest" >&2
        else
            echo "Warning: cannot remove stale published log $dest" >&2
        fi
    fi
    return 0
}

grq_publish_host_log() {
    local log_dir="${1:-}" node_pid="${2:-}" dest="${3:-}" now="${4:-}"
    local src mtime source_ts="" when="" expired=0 dest_dir body tmp header
    if ! _grq_is_uint "$now"; then
        echo "Error: invalid current time '$now'" >&2
        return 1
    fi
    now=$((10#$now))
    # GRQ #5913: an explicit logless heartbeat invalidates this user's last log.
    if [ "$node_pid" = no-current-run-log ]; then
        rm -f "$dest" || return 1
        return 2
    fi
    if [ -n "$node_pid" ]; then
        src="$log_dir/node-$node_pid.log"
    else
        src="$log_dir/node.log"
    fi
    if [ ! -f "$src" ]; then
        echo "Warning: no local log at $src; nothing published (a different run's log is never substituted)" >&2
        return 2
    fi
    if mtime=$(grq_file_mtime "$src"); then
        source_ts=$((10#$mtime))
        if [ "$source_ts" -gt "$now" ]; then
            source_ts="$now"
        fi
        when=$(grq_epoch_to_utc_iso "$source_ts") || when=""
        if grq_log_is_expired "$source_ts" "$now"; then
            expired=1
        fi
    else
        echo "Warning: cannot read the modification time of $src; treating it as expired" >&2
        expired=1
    fi
    if [ "$expired" -eq 1 ]; then
        if [ -n "$when" ]; then
            echo "Warning: local log $src was last written $when, more than seven days ago; not published" >&2
        else
            echo "Warning: local log $src has no known write time; not published" >&2
        fi
        _grq_drop_stale_dest "$dest" "$now"
        return 3
    fi

    dest_dir=$(dirname "$dest")
    if ! mkdir -p "$dest_dir"; then
        echo "Warning: cannot create $dest_dir" >&2
        return 1
    fi
    body="$dest.body.$$"
    tmp="$dest.tmp.$$"
    if ! grq_copy_log_tail "$src" "$body"; then
        rm -f "$body" "$tmp"
        return 1
    fi
    if ! header=$(grq_log_header_line "$source_ts" "$(basename "$src")"); then
        rm -f "$body" "$tmp"
        return 1
    fi
    if ! { printf '%s\n' "$header"; cat "$body"; } > "$tmp"; then
        rm -f "$body" "$tmp"
        return 1
    fi
    if ! mv -f "$tmp" "$dest"; then
        rm -f "$body" "$tmp"
        return 1
    fi
    rm -f "$body"
    return 0
}

grq_legacy_log_ts() {
    local root="${1:-}" rel="${2:-}" line hash ct shallow boundary_file=""
    line=$(git -C "$root" log -1 --format='%H %ct' -- "$rel" 2>/dev/null) || return 1
    if [ -z "$line" ]; then
        return 1
    fi
    hash="${line%% *}"
    ct="${line#* }"
    if ! _grq_is_uint "$ct"; then
        return 1
    fi
    # A shallow boundary commit says nothing about when the file changed.
    shallow=$(git -C "$root" rev-parse --is-shallow-repository 2>/dev/null) || shallow=""
    if [ "$shallow" = "true" ]; then
        boundary_file=$(git -C "$root" rev-parse --git-path shallow 2>/dev/null) || boundary_file=""
        if [ -n "$boundary_file" ]; then
            case "$boundary_file" in
                /*) ;;
                *) boundary_file="$root/$boundary_file" ;;
            esac
            if [ -f "$boundary_file" ] && grep -Fxq "$hash" "$boundary_file"; then
                return 1
            fi
        fi
    fi
    echo "$ct"
}

grq_log_source_ts() {
    local root="${1:-}" rel="${2:-}" rest slug name dir base ts
    case "$rel" in
        docs/*) rest="${rel#docs/}" ;;
        *) return 1 ;;
    esac
    case "$rest" in
        logs/*)
            # Task log: docs/logs/<slug>/<name>.log
            rest="${rest#logs/}"
            slug="${rest%%/*}"
            name="${rest#*/}"
            if [ -z "$slug" ] || [ "$name" = "$rest" ]; then return 1; fi
            case "$name" in
                */*|'') return 1 ;;
                *.log) ;;
                *) return 1 ;;
            esac
            if ts=$(grq_failure_log_name_ts "$name"); then
                echo "$ts"
                return 0
            fi
            grq_legacy_log_ts "$root" "$rel"
            return $?
            ;;
        *)
            # Host log: docs/<dir>/node*.log
            dir="${rest%%/*}"
            base="${rest#*/}"
            if [ -z "$dir" ] || [ "$base" = "$rest" ] || [ "$dir" = "logs" ]; then return 1; fi
            case "$base" in
                */*) return 1 ;;
                node*.log) ;;
                *) return 1 ;;
            esac
            if ts=$(grq_log_header_ts "$root/$rel"); then
                echo "$ts"
                return 0
            fi
            grq_legacy_log_ts "$root" "$rel"
            return $?
            ;;
    esac
}

# True (0) when a reference is usable: a non-empty relative path under docs/
# that names an existing regular file.
_grq_log_ref_is_live() {
    local root="${1:-}" ref="${2:-}"
    if [ -z "$ref" ]; then return 1; fi
    case "$ref" in
        *..*|/*) return 1 ;;
    esac
    [ -f "$root/docs/$ref" ]
}

# Clears the dead references in one JSON file. Prints the removals on stdout.
_grq_clear_dead_refs_in() {
    local root="${1:-}" rel="${2:-}" candidates_filter="${3:-}" rewrite_filter="${4:-}"
    local file="$root/$rel" candidates="" dead="" line kind ref keys tmp disp
    if ! candidates=$(jq -c "$candidates_filter" "$file"); then
        echo "Error: cannot read $rel as JSON" >&2
        return 1
    fi
    while IFS= read -r line; do
        if [ -z "$line" ]; then continue; fi
        if ! kind=$(printf '%s\n' "$line" | jq -r '.[1] | type'); then return 1; fi
        if [ "$kind" = "string" ]; then
            if ! ref=$(printf '%s\n' "$line" | jq -r '.[1]'); then return 1; fi
            if _grq_log_ref_is_live "$root" "$ref"; then continue; fi
        fi
        dead="${dead}${line}"$'\n'
    done <<< "$candidates"
    if [ -z "$dead" ]; then
        return 0
    fi
    if ! keys=$(printf '%s' "$dead" | jq -cs 'map(.[0])'); then return 1; fi
    tmp="$file.tmp.$$"
    if ! jq --argjson dead "$keys" "$rewrite_filter" "$file" > "$tmp"; then
        rm -f "$tmp"
        return 1
    fi
    if ! mv -f "$tmp" "$file"; then
        rm -f "$tmp"
        return 1
    fi
    while IFS= read -r line; do
        if [ -z "$line" ]; then continue; fi
        disp=$(printf '%s\n' "$line" | jq -r '.[1] | if type == "string" then . else tojson end') || disp=""
        echo "Cleared dead log reference $disp in $rel"
    done <<< "$dead"
    return 0
}

grq_clear_dead_log_refs() {
    local root="${1:-}" rc=0 f
    if ! command -v jq >/dev/null 2>&1; then
        echo "Error: jq is required to clear dead log references" >&2
        return 1
    fi
    if [ -f "$root/docs/repos.json" ]; then
        _grq_clear_dead_refs_in "$root" "docs/repos.json" "$_GRQ_REPOS_CANDIDATES" "$_GRQ_REPOS_REWRITE" || rc=1
    fi
    for f in "$root"/docs/hosts/*.json; do
        if [ ! -f "$f" ]; then continue; fi
        _grq_clear_dead_refs_in "$root" "docs/hosts/${f##*/}" "$_GRQ_HOSTS_CANDIDATES" "$_GRQ_HOSTS_REWRITE" || rc=1
    done
    for f in "$root"/docs/feeds/*.json; do
        if [ ! -f "$f" ]; then continue; fi
        _grq_clear_dead_refs_in "$root" "docs/feeds/${f##*/}" "$_GRQ_FEEDS_CANDIDATES" "$_GRQ_FEEDS_REWRITE" || rc=1
    done
    return "$rc"
}

grq_prune_expired_logs() {
    local root="${1:-}" now="${2:-}" candidates="" task_logs="" f rel ts r iso d
    local rc=0 pruned=0 kept=0 unknown=0
    if ! _grq_is_uint "$now"; then
        echo "Error: invalid current time '$now'" >&2
        return 1
    fi
    if [ -d "$root/docs" ]; then
        # A missing docs/logs must not empty the whole list (pipefail would
        # fail the pipeline), so each find is checked on its own.
        candidates=$(find "$root/docs" -mindepth 2 -maxdepth 2 -type f -name 'node*.log' 2>/dev/null) \
            || candidates=""
        if [ -d "$root/docs/logs" ]; then
            task_logs=$(find "$root/docs/logs" -mindepth 2 -maxdepth 2 -type f -name '*.log' 2>/dev/null) \
                || task_logs=""
            candidates="$candidates"$'\n'"$task_logs"
        fi
        candidates=$(printf '%s\n' "$candidates" | LC_ALL=C sort) || candidates=""
    fi
    while IFS= read -r f; do
        if [ -z "$f" ]; then continue; fi
        # Host candidates must not sit directly in docs/logs/ (task logs live one level down).
        case "$f" in
            "$root/docs/logs/"*/*) ;;
            "$root/docs/logs/"*) continue ;;
        esac
        rel="${f#"$root"/}"
        ts=$(grq_log_source_ts "$root" "$rel") || ts=""
        r=0
        if [ -n "$ts" ]; then
            grq_log_is_expired "$ts" "$now" || r=$?
        else
            r=2
        fi
        case "$r" in
            0)
                iso=$(grq_epoch_to_utc_iso "$ts") || iso="an unknown time"
                if rm -f "$f"; then
                    echo "Pruned $rel (written $iso)"
                    pruned=$((pruned + 1))
                else
                    echo "Error: could not delete $rel" >&2
                    rc=1
                fi
                ;;
            1)
                kept=$((kept + 1))
                ;;
            *)
                echo "Warning: cannot determine when $rel was written; kept (not checked)" >&2
                unknown=$((unknown + 1))
                ;;
        esac
    done <<< "$candidates"

    if [ -d "$root/docs/logs" ]; then
        for d in "$root"/docs/logs/*; do
            if [ ! -d "$d" ]; then continue; fi
            rmdir "$d" 2>/dev/null || true
        done
    fi

    if ! grq_clear_dead_log_refs "$root"; then
        rc=1
    fi
    echo "Log retention: pruned $pruned, kept $kept, unknown age $unknown"
    return "$rc"
}

grq_log_prune_due() {
    local stamp="${1:-}" now="${2:-}" last=""
    if ! _grq_is_uint "$now"; then return 2; fi
    now=$((10#$now))
    if [ -f "$stamp" ]; then
        last=$(tr -d '[:space:]' < "$stamp" 2>/dev/null) || last=""
    fi
    if ! _grq_is_uint "$last"; then
        return 0
    fi
    last=$((10#$last))
    if [ "$last" -gt "$now" ]; then
        return 0
    fi
    if [ $((now - last)) -ge "$GRQ_LOG_PRUNE_INTERVAL_SECS" ]; then
        return 0
    fi
    return 1
}

grq_log_prune_record() {
    local stamp="${1:-}" now="${2:-}" tmp
    if ! _grq_is_uint "$now"; then return 1; fi
    if ! mkdir -p "$(dirname "$stamp")"; then return 1; fi
    tmp="$stamp.tmp.$$"
    if ! printf '%s\n' "$now" > "$tmp"; then
        rm -f "$tmp"
        return 1
    fi
    if ! mv -f "$tmp" "$stamp"; then
        rm -f "$tmp"
        return 1
    fi
    return 0
}

# Uses grq_run_git (timeout wrapper) when git-retry.sh is loaded, else git.
_grq_prune_git() {
    if declare -F grq_run_git >/dev/null 2>&1; then
        grq_run_git "$@"
    else
        git "$@"
    fi
}

_grq_prune_delays() {
    if declare -F grq_backoff_delays >/dev/null 2>&1; then
        grq_backoff_delays
    else
        echo "5 15 30"
    fi
}

# Sleeps for the delay belonging to attempt <n> (1-based). Past the end of the
# delay list the last delay is reused.
_grq_prune_sleep_before_retry() {
    local want="${1:-1}" n=0 word="" chosen=0 delays
    delays=$(_grq_prune_delays)
    for word in $delays; do
        n=$((n + 1))
        chosen="$word"
        if [ "$n" -ge "$want" ]; then break; fi
    done
    if ! _grq_is_uint "$chosen"; then chosen=0; fi
    sleep "$chosen"
}

# Runs inside the repository (the caller has cd'd into it).
_grq_prune_and_push_in_repo() {
    local now="${1:-}" max="${2:-3}" branch="" attempt=1 base="" ahead=""
    local fetch_err="" push_err="" first=""
    branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) || branch=""
    if [ -z "$branch" ] || [ "$branch" = "HEAD" ]; then
        echo "Warning: refusing to prune logs on a detached HEAD" >&2
        return 1
    fi
    if [ -n "$(git status --porcelain --untracked-files=no 2>/dev/null)" ]; then
        echo "Warning: refusing to prune logs: tracked files have local changes" >&2
        return 1
    fi

    while [ "$attempt" -le "$max" ]; do
        if ! fetch_err=$(_grq_prune_git fetch origin "$branch" 2>&1 >/dev/null); then
            first="${fetch_err%%$'\n'*}"
            echo "Warning: fetch of origin/$branch failed (attempt $attempt of $max): $first" >&2
            if [ "$attempt" -lt "$max" ]; then _grq_prune_sleep_before_retry "$attempt"; fi
            attempt=$((attempt + 1))
            continue
        fi

        ahead=$(git rev-list --count "origin/$branch..HEAD" 2>/dev/null) || ahead=""
        if [ "$ahead" != "0" ]; then
            echo "Warning: local $branch has commits not on origin/$branch; refusing to prune" >&2
            return 1
        fi
        if ! git merge -q --ff-only "origin/$branch" >/dev/null 2>&1; then
            echo "Warning: cannot fast-forward $branch to origin/$branch; refusing to prune" >&2
            return 1
        fi

        base=$(git rev-parse HEAD 2>/dev/null) || return 1
        if ! grq_prune_expired_logs "." "$now"; then
            git reset -q --hard "$base"
            echo "Warning: log prune failed; working tree restored to $base" >&2
            return 1
        fi
        if [ -z "$(git status --porcelain -- docs 2>/dev/null)" ]; then
            return 0
        fi

        if ! git add -A docs; then
            git reset -q --hard "$base"
            return 1
        fi
        if ! git commit -q -m "Prune health logs older than seven days" >/dev/null 2>&1; then
            git reset -q --hard "$base"
            echo "Warning: could not commit the log prune" >&2
            return 1
        fi
        if push_err=$(_grq_prune_git push origin "HEAD:$branch" 2>&1 >/dev/null); then
            return 0
        fi
        first="${push_err%%$'\n'*}"
        echo "Warning: log prune push rejected (attempt $attempt of $max): $first" >&2

        # Drop only our own prune commit, then re-decide on the next fetched tip.
        if [ "$(git rev-parse HEAD^ 2>/dev/null)" != "$base" ]; then
            echo "Error: unexpected history after the log prune commit; not rolling back" >&2
            return 1
        fi
        git reset -q --hard "$base" || return 1
        if [ "$attempt" -lt "$max" ]; then _grq_prune_sleep_before_retry "$attempt"; fi
        attempt=$((attempt + 1))
    done
    echo "ERROR: log prune not pushed after $max attempts" >&2
    return 1
}

grq_prune_logs_and_push() {
    local root="${1:-}" now="${2:-}" max="${3:-3}"
    if ! _grq_is_uint "$now"; then
        echo "Error: invalid current time '$now'" >&2
        return 1
    fi
    if ! _grq_is_uint "$max" || [ "$((10#$max))" -eq 0 ]; then
        max=3
    else
        max=$((10#$max))
    fi
    if [ ! -d "$root" ]; then
        echo "Error: no such repository $root" >&2
        return 1
    fi
    ( cd "$root" && _grq_prune_and_push_in_repo "$now" "$max" )
}

grq_run_daily_log_prune() {
    local root="${1:-}" stamp="${2:-}" now="${3:-}" no_git="${4:-false}" due=0 rc=0
    grq_log_prune_due "$stamp" "$now" || due=$?
    case "$due" in
        0) ;;
        1)
            echo "Log retention: last prune was under 24 hours ago; not due"
            return 0
            ;;
        *)
            echo "Error: invalid current time '$now'" >&2
            return 1
            ;;
    esac
    if [ "$no_git" = "true" ]; then
        grq_prune_expired_logs "$root" "$now" || rc=1
    else
        grq_prune_logs_and_push "$root" "$now" || rc=1
    fi
    if [ "$rc" -ne 0 ]; then
        echo "Warning: log retention prune failed; it will be retried on the next run" >&2
        return 1
    fi
    if ! grq_log_prune_record "$stamp" "$now"; then
        echo "Warning: could not record the log prune time in $stamp" >&2
        return 1
    fi
    return 0
}
