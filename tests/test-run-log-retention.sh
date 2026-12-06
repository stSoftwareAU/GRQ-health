#!/bin/bash
# Test for Issue #221: run.sh's publish_user_log and run_daily_log_prune apply
# one seven-day retention rule to every published log.
#
# These tests drive the real functions lifted out of run.sh by
# tests/health-harness.sh, together with the real helpers/log-retention.sh
# they call. Times are fixed epochs (NOW below), so no assertion depends on
# the clock.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
export RUN_SH="$REPO_ROOT/run.sh"
export TZ=UTC

echo "Testing Issue #221: seven-day retention for published logs"
echo "=========================================================="
echo ""

PASS_COUNT=0
FAIL_COUNT=0

pass_test() {
    echo "  PASS: $1"
    PASS_COUNT=$((PASS_COUNT + 1))
}

fail_test() {
    echo "  FAIL: $1"
    FAIL_COUNT=$((FAIL_COUNT + 1))
}

# check <description> <command...>: records a pass when the command succeeds.
check() {
    local desc="$1"
    shift
    if "$@"; then
        pass_test "$desc"
    else
        fail_test "$desc"
    fi
}

WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT

# shellcheck source=tests/health-harness.sh
source "$SCRIPT_DIR/health-harness.sh"

# 2026-12-05T19:46:40Z. Every other time in this file is relative to it.
NOW=1796500000
EIGHT_DAYS=$((8 * 86400))

PUBLISH_CALL=". \"$REPO_ROOT/helpers/git-retry.sh\"; . \"$REPO_ROOT/helpers/log-retention.sh\"; publish_user_log"
PRUNE_CALL=". \"$REPO_ROOT/helpers/git-retry.sh\"; . \"$REPO_ROOT/helpers/log-retention.sh\"; run_daily_log_prune"

# set_mtime <epoch> <file>: sets both access and modification time.
set_mtime() {
    perl -e 'utime($ARGV[0],$ARGV[0],$ARGV[1]) or die' "$1" "$2"
}

# new_case <name>: a fresh harness directory with a HOME that holds logs/.
new_case() {
    local dir="$WORK_DIR/$1"
    mkdir -p "$dir/home/logs"
    printf '%s' "$dir"
}

# run_case <dir> <assignments...>: runs the harness, output in <dir>/out.txt.
# The status is left in LAST_HARNESS_STATUS by run_health_harness.
run_case() {
    local dir="$1"
    shift
    run_health_harness "$dir" "$@" > "$dir/out.txt" 2>&1 || true
}

# Case 1: a fresh node-<pid>.log is published with a source-time header.
echo "Case 1: fresh node-<pid>.log is published with its source-time header"
dir=$(new_case fresh)
build_health_harness "$dir" "$PUBLISH_CALL"
printf 'first line\nsecond line\n' > "$dir/home/logs/node-77.log"
set_mtime $((NOW - 3600)) "$dir/home/logs/node-77.log"
run_case "$dir" HOME="$dir/home" HOSTNAME=H USER_SLUG=u CURRENT_TS="$NOW" NODE_PID=77
check "publish exits 0" [ "$LAST_HARNESS_STATUS" = "0" ]
check "docs/H/node-u.log is written" test -f "$dir/docs/H/node-u.log"
check "first line is the header with the source write time" \
    [ "$(head -n 1 "$dir/docs/H/node-u.log")" = "[grq-log source_ts=1796496400 source_utc=2026-12-05T18:46:40Z source=node-77.log]" ]
check "source lines follow the header" \
    [ "$(tail -n +2 "$dir/docs/H/node-u.log")" = "$(printf 'first line\nsecond line')" ]

# Case 2: a source above GRQ_LOG_TAIL_BYTES is published as a bounded tail.
echo "Case 2: large source is published as a bounded tail"
dir=$(new_case large)
build_health_harness "$dir" "$PUBLISH_CALL"
for i in $(seq 1 20000); do
    echo "log line number $i with some padding to make it longer"
done > "$dir/home/logs/node-77.log"
set_mtime $((NOW - 3600)) "$dir/home/logs/node-77.log"
run_case "$dir" HOME="$dir/home" HOSTNAME=H USER_SLUG=u CURRENT_TS="$NOW" NODE_PID=77 GRQ_LOG_TAIL_BYTES=4096
check "large publish exits 0" [ "$LAST_HARNESS_STATUS" = "0" ]
LARGE_SIZE=$(wc -c < "$dir/docs/H/node-u.log" | tr -d '[:space:]')
check "published log is bounded to the tail limit (${LARGE_SIZE} bytes)" \
    [ "$LARGE_SIZE" -le $((4096 + 400)) ]
check "published log keeps the newest source line" \
    [ "$(tail -n 1 "$dir/docs/H/node-u.log")" = "$(tail -n 1 "$dir/home/logs/node-77.log")" ]

# Case 3: a missing node-<pid>.log is never replaced by a fresh node.log.
echo "Case 3: missing node-<pid>.log is not substituted by node.log"
dir=$(new_case missing-pid)
build_health_harness "$dir" "$PUBLISH_CALL"
printf 'another run log\n' > "$dir/home/logs/node.log"
set_mtime $((NOW - 3600)) "$dir/home/logs/node.log"
run_case "$dir" HOME="$dir/home" HOSTNAME=H USER_SLUG=u CURRENT_TS="$NOW" NODE_PID=77
check "publish returns 2 (no local log)" [ "$LAST_HARNESS_STATUS" = "2" ]
check "the never-substituted warning is printed" grep -q 'never substituted' "$dir/out.txt"
check "docs/H/node-u.log is not written" test ! -e "$dir/docs/H/node-u.log"

# Case 4: an expired source removes a stale headerless published log.
echo "Case 4: expired source removes the stale published log"
dir=$(new_case expired-source)
build_health_harness "$dir" "$PUBLISH_CALL"
printf 'old run log\n' > "$dir/home/logs/node-77.log"
set_mtime $((NOW - EIGHT_DAYS)) "$dir/home/logs/node-77.log"
mkdir -p "$dir/docs/H"
printf 'headerless body from before the header existed\n' > "$dir/docs/H/node-u.log"
run_case "$dir" HOME="$dir/home" HOSTNAME=H USER_SLUG=u CURRENT_TS="$NOW" NODE_PID=77
check "publish returns 3 (expired source)" [ "$LAST_HARNESS_STATUS" = "3" ]
check "stale headerless docs/H/node-u.log is removed" test ! -e "$dir/docs/H/node-u.log"

# Case 5: the daily prune removes expired task and host logs, keeps fresh
# ones, records the stamp, and does nothing again within a day.
echo "Case 5: daily prune removes expired logs and is gated to once a day"
dir=$(new_case prune)
build_health_harness "$dir" "$PRUNE_CALL"
mkdir -p "$dir/docs/logs/T" "$dir/docs/H"
printf 'old task log\n' > "$dir/docs/logs/T/20261120-000000.log"
printf '[grq-log source_ts=1795808800 source_utc=2026-11-27T19:46:40Z source=node-v.log]\nold host body\n' \
    > "$dir/docs/H/node-v.log"
printf 'fresh task log\n' > "$dir/docs/logs/T/20261205-000000.log"
run_case "$dir" NO_GIT=true BASE_DIR="$dir" HEALTH_STATE_DIR="$dir/.health-state" CURRENT_TS="$NOW"
check "first prune exits 0" [ "$LAST_HARNESS_STATUS" = "0" ]
check "expired task log (by name) is removed" test ! -e "$dir/docs/logs/T/20261120-000000.log"
check "expired host log (by header) is removed" test ! -e "$dir/docs/H/node-v.log"
check "fresh task log is kept" test -f "$dir/docs/logs/T/20261205-000000.log"
check "prune stamp records NOW" \
    [ "$(tr -d '[:space:]' < "$dir/.health-state/log-prune-ts")" = "$NOW" ]

printf 'newly expired task log\n' > "$dir/docs/logs/T/20261120-120000.log"
run_case "$dir" NO_GIT=true BASE_DIR="$dir" HEALTH_STATE_DIR="$dir/.health-state" CURRENT_TS=$((NOW + 3600))
check "second prune within a day exits 0" [ "$LAST_HARNESS_STATUS" = "0" ]
check "second prune within a day does not remove an expired log" \
    test -f "$dir/docs/logs/T/20261120-120000.log"

echo ""
echo "=========================================================="
echo "Passed: $PASS_COUNT  Failed: $FAIL_COUNT"

if [ "$FAIL_COUNT" -gt 0 ]; then
    exit 1
fi
