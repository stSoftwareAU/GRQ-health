#!/bin/bash
# Test for Issue #221: failure logs in repos.sh use their genuine source write
# time. The stored name is the source's UTC write time, and a log last written
# more than seven days ago is not published (the failure is still recorded,
# without a log link).

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPOS_SCRIPT="$SCRIPT_DIR/../helpers/repos.sh"
RETENTION_LIB="$SCRIPT_DIR/../helpers/log-retention.sh"
TAIL_LIB="$SCRIPT_DIR/../helpers/log-tail.sh"

echo "Testing Issue #221: repos.sh failure log retention"
echo "================================================="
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

# expect_eq <label> <got> <want>
expect_eq() {
    if [ "$2" = "$3" ]; then
        pass_test "$1"
    else
        fail_test "$1 (got: '$2', want: '$3')"
    fi
}

TMPDIR_BASE=$(mktemp -d)
trap 'rm -rf "$TMPDIR_BASE"' EXIT

NOW=$(date +%s)
DAY=86400

# Expected names are computed with perl, never with the library under test.
epoch_to_stamp() {
    perl -MPOSIX -e 'print strftime("%Y%m%d-%H%M%S", gmtime($ARGV[0]))' "$1"
}

# Sets the access and modification time of a file to an epoch.
set_mtime() {
    perl -e 'utime($ARGV[0],$ARGV[0],$ARGV[1]) or die "utime failed\n"' "$1" "$2"
}

# Creates a fixture with the given repos.json, the real repos.sh and its
# log retention and log tail libraries. Echoes the fixture directory.
setup_test_env() {
    local repos_json="$1"
    local test_dir
    test_dir=$(mktemp -d "$TMPDIR_BASE/fixture.XXXXXX")
    mkdir -p "$test_dir/docs" "$test_dir/helpers"
    printf '%s\n' "$repos_json" > "$test_dir/docs/repos.json"
    cp "$REPOS_SCRIPT" "$test_dir/helpers/repos.sh"
    cp "$RETENTION_LIB" "$test_dir/helpers/log-retention.sh"
    cp "$TAIL_LIB" "$test_dir/helpers/log-tail.sh"
    chmod +x "$test_dir/helpers/repos.sh"
    echo "$test_dir"
}

# Runs repos.sh in dry-run failed mode against a fixture (stdin from /dev/null).
# Sets RC; stdout and stderr go to "<fixture>.out" and "<fixture>.err".
run_repos() {
    local test_dir="$1"
    shift
    RC=0
    bash "$test_dir/helpers/repos.sh" --dry-run --project-root "$test_dir" --skip-rate-limit "$@" \
        >"$test_dir.out" 2>"$test_dir.err" </dev/null || RC=$?
}

# Reads a field of the Quality (or named) repos.json entry; ABSENT when the key is missing.
repo_field() {
    local test_dir="$1" name="$2" field="$3"
    jq -r --arg name "$name" --arg field "$field" \
        '.repos[] | select(.name == $name) | if has($field) then .[$field] | tostring else "ABSENT" end' \
        "$test_dir/docs/repos.json"
}

# Lists the stored task log names (basenames) for a fixture task directory.
stored_logs() {
    find "$1" -maxdepth 1 -name '*.log' -type f 2>/dev/null | sed 's|.*/||' | sort
}

# --------------------------------------------------------------------------
# Case a: a 2-day-old log is stored under its source write time
# --------------------------------------------------------------------------
echo "Case a: log written two days ago is stored under its write time..."
TEST_DIR=$(setup_test_env '{"repos": [{"name": "Quality", "last_commit_ts": 1776265324}]}')
LOG_FILE="$TMPDIR_BASE/case_a.log"
echo "case a error output" > "$LOG_FILE"
SOURCE_EPOCH=$((NOW - 2 * DAY))
set_mtime "$SOURCE_EPOCH" "$LOG_FILE"
WANT_STAMP=$(epoch_to_stamp "$SOURCE_EPOCH")

run_repos "$TEST_DIR" "Quality" --failed --log "$LOG_FILE"
expect_eq "case a: exit code 0" "$RC" "0"
if [ -f "$TEST_DIR/docs/logs/Quality/$WANT_STAMP.log" ]; then
    pass_test "case a: log stored as docs/logs/Quality/$WANT_STAMP.log"
else
    fail_test "case a: expected docs/logs/Quality/$WANT_STAMP.log; stored: $(stored_logs "$TEST_DIR/docs/logs/Quality")"
fi
expect_eq "case a: last_failure_log" "$(repo_field "$TEST_DIR" Quality last_failure_log)" "logs/Quality/$WANT_STAMP.log"
if grep -q "status=failed-recorded reason=failure-recorded name='Quality'" "$TEST_DIR.err"; then
    pass_test "case a: status line failed-recorded"
else
    fail_test "case a: status line missing failed-recorded (stderr: $(cat "$TEST_DIR.err"))"
fi

# --------------------------------------------------------------------------
# Case b: a log older than seven days is not published; the failure is recorded
# --------------------------------------------------------------------------
echo "Case b: log written eight days ago is not published..."
TEST_DIR=$(setup_test_env '{"repos": [{"name": "Quality", "last_commit_ts": 1776265324, "last_failure_ts": 1600000000, "last_failure_log": "logs/Quality/20200101-000000.log", "last_failure_exit_code": 9, "last_failure_message": "old"}]}')
LOG_FILE="$TMPDIR_BASE/case_b.log"
echo "case b error output" > "$LOG_FILE"
set_mtime "$((NOW - 8 * DAY))" "$LOG_FILE"

run_repos "$TEST_DIR" "Quality" --failed --log "$LOG_FILE" --exit-code 2 --message "new"
expect_eq "case b: exit code 0" "$RC" "0"
if grep -q "more than seven days ago" "$TEST_DIR.err"; then
    pass_test "case b: stderr warns about seven days"
else
    fail_test "case b: stderr lacks 'more than seven days ago' (stderr: $(cat "$TEST_DIR.err"))"
fi
expect_eq "case b: no new log stored" "$(stored_logs "$TEST_DIR/docs/logs/Quality" | wc -l | tr -d ' ')" "0"
expect_eq "case b: last_failure_log absent" "$(repo_field "$TEST_DIR" Quality last_failure_log)" "ABSENT"
LAST_FAILURE_TS=$(repo_field "$TEST_DIR" Quality last_failure_ts)
if [ "$LAST_FAILURE_TS" -ge "$NOW" ] 2>/dev/null; then
    pass_test "case b: last_failure_ts updated ($LAST_FAILURE_TS)"
else
    fail_test "case b: last_failure_ts not updated (got: $LAST_FAILURE_TS)"
fi
expect_eq "case b: last_failure_exit_code is new" "$(repo_field "$TEST_DIR" Quality last_failure_exit_code)" "2"
expect_eq "case b: last_failure_message is new" "$(repo_field "$TEST_DIR" Quality last_failure_message)" "new"
expect_eq "case b: last_commit_ts untouched" "$(repo_field "$TEST_DIR" Quality last_commit_ts)" "1776265324"

# --------------------------------------------------------------------------
# Case c: a brand-new task with an expired log gets an entry without a log link
# --------------------------------------------------------------------------
echo "Case c: new task with an expired log is recorded without a log..."
TEST_DIR=$(setup_test_env '{"repos": []}')
LOG_FILE="$TMPDIR_BASE/case_c.log"
echo "case c error output" > "$LOG_FILE"
set_mtime "$((NOW - 8 * DAY))" "$LOG_FILE"

run_repos "$TEST_DIR" "Gamma" --failed --log "$LOG_FILE"
expect_eq "case c: exit code 0" "$RC" "0"
expect_eq "case c: one entry for Gamma" "$(jq '[.repos[] | select(.name == "Gamma")] | length' "$TEST_DIR/docs/repos.json")" "1"
LAST_FAILURE_TS=$(repo_field "$TEST_DIR" Gamma last_failure_ts)
if [ "$LAST_FAILURE_TS" != "ABSENT" ] && [ "$LAST_FAILURE_TS" -gt 0 ] 2>/dev/null; then
    pass_test "case c: last_failure_ts recorded ($LAST_FAILURE_TS)"
else
    fail_test "case c: last_failure_ts missing (got: $LAST_FAILURE_TS)"
fi
expect_eq "case c: no last_failure_log key" "$(repo_field "$TEST_DIR" Gamma last_failure_log)" "ABSENT"

# --------------------------------------------------------------------------
# Case d: a log just inside the seven-day window is stored
# --------------------------------------------------------------------------
echo "Case d: log written 7 days minus 120 seconds ago is stored..."
TEST_DIR=$(setup_test_env '{"repos": [{"name": "Quality", "last_commit_ts": 1776265324}]}')
LOG_FILE="$TMPDIR_BASE/case_d.log"
echo "case d error output" > "$LOG_FILE"
SOURCE_EPOCH=$((NOW - 7 * DAY + 120))
set_mtime "$SOURCE_EPOCH" "$LOG_FILE"
WANT_STAMP=$(epoch_to_stamp "$SOURCE_EPOCH")

run_repos "$TEST_DIR" "Quality" --failed --log "$LOG_FILE"
expect_eq "case d: exit code 0" "$RC" "0"
if [ -f "$TEST_DIR/docs/logs/Quality/$WANT_STAMP.log" ]; then
    pass_test "case d: log stored as docs/logs/Quality/$WANT_STAMP.log"
else
    fail_test "case d: expected docs/logs/Quality/$WANT_STAMP.log; stored: $(stored_logs "$TEST_DIR/docs/logs/Quality")"
fi
expect_eq "case d: last_failure_log" "$(repo_field "$TEST_DIR" Quality last_failure_log)" "logs/Quality/$WANT_STAMP.log"

# --------------------------------------------------------------------------
# Case e: stdin is dated by the time repos.sh read it
# --------------------------------------------------------------------------
echo "Case e: stdin log is dated by the read time..."
TEST_DIR=$(setup_test_env '{"repos": [{"name": "Quality", "last_commit_ts": 1776265324}]}')
STDIN_FILE="$TMPDIR_BASE/case_e.stdin"
echo "case e stdin output" > "$STDIN_FILE"
BEFORE_STAMP=$(epoch_to_stamp "$(date +%s)")
RC=0
bash "$TEST_DIR/helpers/repos.sh" --dry-run --project-root "$TEST_DIR" --skip-rate-limit \
    "Quality" --failed --log - <"$STDIN_FILE" >"$TEST_DIR.out" 2>"$TEST_DIR.err" || RC=$?
AFTER_STAMP=$(epoch_to_stamp "$(date +%s)")
expect_eq "case e: exit code 0" "$RC" "0"
E_NAMES=$(stored_logs "$TEST_DIR/docs/logs/Quality")
expect_eq "case e: exactly one stored log" "$(printf '%s\n' "$E_NAMES" | grep -c '.')" "1"
E_BASE="${E_NAMES%.log}"
E_STAMP="${E_BASE:0:15}"
if [ -n "$E_STAMP" ] && ! [[ "$E_STAMP" < "$BEFORE_STAMP" ]] && ! [[ "$E_STAMP" > "$AFTER_STAMP" ]]; then
    pass_test "case e: stamp $E_STAMP lies between $BEFORE_STAMP and $AFTER_STAMP"
else
    fail_test "case e: stamp '$E_STAMP' not between '$BEFORE_STAMP' and '$AFTER_STAMP'"
fi
expect_eq "case e: last_failure_log" "$(repo_field "$TEST_DIR" Quality last_failure_log)" "logs/Quality/$E_NAMES"
expect_eq "case e: stored content" "$(cat "$TEST_DIR/docs/logs/Quality/$E_NAMES" 2>/dev/null)" "case e stdin output"

# --------------------------------------------------------------------------
# Case f: a future mtime is clamped to now
# --------------------------------------------------------------------------
echo "Case f: log with a future mtime is dated by now..."
TEST_DIR=$(setup_test_env '{"repos": [{"name": "Quality", "last_commit_ts": 1776265324}]}')
LOG_FILE="$TMPDIR_BASE/case_f.log"
echo "case f error output" > "$LOG_FILE"
set_mtime "$((NOW + DAY))" "$LOG_FILE"
BEFORE_STAMP=$(epoch_to_stamp "$(date +%s)")
RC=0
run_repos "$TEST_DIR" "Quality" --failed --log "$LOG_FILE"
AFTER_STAMP=$(epoch_to_stamp "$(date +%s)")
expect_eq "case f: exit code 0" "$RC" "0"
F_NAMES=$(stored_logs "$TEST_DIR/docs/logs/Quality")
expect_eq "case f: exactly one stored log" "$(printf '%s\n' "$F_NAMES" | grep -c '.')" "1"
F_BASE="${F_NAMES%.log}"
F_STAMP="${F_BASE:0:15}"
if [ -n "$F_STAMP" ] && ! [[ "$F_STAMP" < "$BEFORE_STAMP" ]] && ! [[ "$F_STAMP" > "$AFTER_STAMP" ]]; then
    pass_test "case f: stamp $F_STAMP lies between $BEFORE_STAMP and $AFTER_STAMP"
else
    fail_test "case f: stamp '$F_STAMP' not between '$BEFORE_STAMP' and '$AFTER_STAMP'"
fi
expect_eq "case f: last_failure_log" "$(repo_field "$TEST_DIR" Quality last_failure_log)" "logs/Quality/$F_NAMES"

# --------------------------------------------------------------------------
# Summary
# --------------------------------------------------------------------------
echo ""
echo "================================================="
echo "Passed: $PASS_COUNT  Failed: $FAIL_COUNT"

if [ "$FAIL_COUNT" -gt 0 ]; then
    exit 1
fi
