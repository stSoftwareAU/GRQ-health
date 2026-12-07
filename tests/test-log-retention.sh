#!/bin/bash
# Test for Issue #221: every published health log is kept for seven days after
# its source was written, measured from genuine source timestamps.
#
# Covers helpers/log-retention.sh: the expiry boundary, UTC date arithmetic,
# publishing with a source-time header, pruning of dormant host and task logs,
# the legacy commit-time fallback, shallow clones, dead log references, the
# race-safe push, refusals and daily gating.

set -euo pipefail

# Fixed timezone so literal epochs and touch -t stamps agree.
export TZ=UTC

# Ignore git config injected through the environment (GIT_CONFIG_COUNT). Such
# config can set core.hooksPath, which would hide the per-clone pre-push hook
# that the concurrency test (11) depends on.
export GIT_CONFIG_COUNT=0

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB="$SCRIPT_DIR/../helpers/log-retention.sh"
RETRY_LIB="$SCRIPT_DIR/../helpers/git-retry.sh"

echo "Testing Issue #221: seven-day retention for every published health log"
echo "======================================================================"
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

WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT

# Instant push retries for the concurrency tests.
export GRQ_PUSH_RETRY_DELAYS_OVERRIDE="0 0 0"

# shellcheck disable=SC1090
. "$RETRY_LIB"
# shellcheck disable=SC1090
. "$LIB"

# 2026-12-05T19:46:40Z. Literal epochs below are relative to this.
NOW=1796500000

check_eq() {
    # check_eq <description> <expected> <actual>
    if [ "$2" = "$3" ]; then
        pass_test "$1"
    else
        fail_test "$1 (expected '$2', got '$3')"
    fi
}

check_rc() {
    # check_rc <description> <expected rc> <command...>
    local desc="$1" want="$2" rc=0
    shift 2
    "$@" >/dev/null 2>&1 || rc=$?
    check_eq "$desc" "$want" "$rc"
}

check_same() {
    # check_same <description> <file a> <file b>
    if cmp -s "$2" "$3"; then
        pass_test "$1"
    else
        fail_test "$1"
    fi
}

check_absent() {
    # check_absent <description> <path>
    if [ -e "$2" ]; then
        fail_test "$1"
    else
        pass_test "$1"
    fi
}

check_present() {
    # check_present <description> <path>
    if [ -e "$2" ]; then
        pass_test "$1"
    else
        fail_test "$1"
    fi
}

check_grep() {
    # check_grep <description> <fixed text> <file>
    if grep -Fq -- "$2" "$3"; then
        pass_test "$1"
    else
        fail_test "$1"
    fi
}

# Sets a file's modification time to an epoch, in UTC (touch -t, portable).
set_mtime() {
    local stamp
    stamp=$(grq_epoch_to_utc_stamp "$2")
    touch -t "${stamp:0:8}${stamp:9:4}.${stamp:13:2}" "$1"
}

init_repo() {
    mkdir -p "$1"
    git -C "$1" init -q
    git -C "$1" config user.name "Retention Test"
    git -C "$1" config user.email "retention@example.invalid"
    git -C "$1" config commit.gpgsign false
}

# commit_at <repo> <epoch> <message>: commits everything at a fixed date.
commit_at() {
    git -C "$1" add -A
    GIT_AUTHOR_DATE="@$2 +0000" GIT_COMMITTER_DATE="@$2 +0000" \
        git -C "$1" commit -q --allow-empty -m "$3"
}

# Expired header timestamp (NOW - 800000) and fresh header timestamp (2026-12-04T12:00:00Z).
OLD_TS=1795700000
FRESH_TS=1796385600
FRESH_HEADER='[grq-log source_ts=1796385600 source_utc=2026-12-04T12:00:00Z source=node-4242.log]'

echo "1. Expiry boundary"
check_rc "age exactly seven days is kept" 1 grq_log_is_expired $((NOW - 604800)) "$NOW"
check_rc "age one second over seven days is expired" 0 grq_log_is_expired $((NOW - 604801)) "$NOW"
check_rc "timestamp in the future is kept" 1 grq_log_is_expired $((NOW + 3600)) "$NOW"
check_rc "non-numeric timestamp is rejected" 2 grq_log_is_expired abc "$NOW"
check_rc "negative timestamp is rejected" 2 grq_log_is_expired -5 "$NOW"
check_rc "non-numeric now is rejected" 2 grq_log_is_expired "$NOW" soon
check_eq "retention period is 604800 seconds" "604800" "$(grq_log_retention_secs)"
echo ""

echo "2. UTC date arithmetic"
check_eq "name 20261130-112326.log is 1796037806" "1796037806" "$(grq_failure_log_name_ts 20261130-112326.log)"
check_eq "name 20240229-000000-2.log is 1709164800" "1709164800" "$(grq_failure_log_name_ts 20240229-000000-2.log)"
check_eq "leap day in a century year (2000) is valid" "951782400" "$(grq_failure_log_name_ts 20000229-000000.log)"
check_rc "20230229-000000.log is rejected (not a leap year)" 1 grq_failure_log_name_ts 20230229-000000.log
check_rc "21000229-000000.log is rejected (2100 is not a leap year)" 1 grq_failure_log_name_ts 21000229-000000.log
check_rc "20261301-000000.log is rejected (month 13)" 1 grq_failure_log_name_ts 20261301-000000.log
check_rc "node-x.log is rejected (no stamp)" 1 grq_failure_log_name_ts node-x.log
check_eq "epoch 1796037806 as ISO" "2026-11-30T11:23:26Z" "$(grq_epoch_to_utc_iso 1796037806)"
check_eq "epoch 1709164800 as stamp" "20240229-000000" "$(grq_epoch_to_utc_stamp 1709164800)"
check_eq "epoch 0 as ISO" "1970-01-01T00:00:00Z" "$(grq_epoch_to_utc_iso 0)"
check_eq "leading zeros are accepted (2026-01-01)" "1767225600" "$(grq_utc_to_epoch 2026 01 01 00 00 00)"
check_rc "2026-02-29 is rejected" 1 grq_utc_to_epoch 2026 02 29 00 00 00
check_rc "hour 24 is rejected" 1 grq_utc_to_epoch 2026 01 01 24 00 00
for epoch in 1796037806 1709164800 951782400 0; do
    stamp=$(grq_epoch_to_utc_stamp "$epoch")
    check_eq "stamp $stamp round-trips to $epoch" "$epoch" "$(grq_failure_log_name_ts "$stamp.log")"
done
echo ""

echo "3. Publishing a fresh host log"
T3="$WORK_DIR/t3"
mkdir -p "$T3/host" "$T3/repo"
printf 'line one\nline two\n' > "$T3/host/node-4242.log"
set_mtime "$T3/host/node-4242.log" "$FRESH_TS"
rc=0
grq_publish_host_log "$T3/host" 4242 "$T3/repo/docs/H1/node-4242.log" "$NOW" >/dev/null 2>&1 || rc=$?
check_eq "fresh source publishes with rc 0" "0" "$rc"
check_eq "first line is the source-time header" \
    "$FRESH_HEADER" "$(head -n 1 "$T3/repo/docs/H1/node-4242.log")"
tail -n +2 "$T3/repo/docs/H1/node-4242.log" > "$T3/body.out"
check_same "remaining lines equal the source" "$T3/host/node-4242.log" "$T3/body.out"
echo ""

echo "4. A missing PID log is never substituted"
T4="$WORK_DIR/t4"
mkdir -p "$T4/host" "$T4/repo/docs/H1"
printf 'another run\n' > "$T4/host/node.log"
set_mtime "$T4/host/node.log" $((NOW - 60))
rc=0
grq_publish_host_log "$T4/host" 4242 "$T4/repo/docs/H1/node-4242.log" "$NOW" >/dev/null 2>"$T4/err" || rc=$?
check_eq "missing node-<pid>.log returns rc 2" "2" "$rc"
check_absent "no destination is created (no substitution)" "$T4/repo/docs/H1/node-4242.log"
check_grep "warning names the refusal" "a different run's log is never substituted" "$T4/err"
printf 'previous publish\n' > "$T4/repo/docs/H1/node-4242.log"
cp "$T4/repo/docs/H1/node-4242.log" "$T4/previous"
rc=0
grq_publish_host_log "$T4/host" 4242 "$T4/repo/docs/H1/node-4242.log" "$NOW" >/dev/null 2>&1 || rc=$?
check_eq "existing destination still gives rc 2" "2" "$rc"
check_same "existing destination is left byte-identical" "$T4/previous" "$T4/repo/docs/H1/node-4242.log"
echo ""

printf 'unrelated sentinel-named file\n' > "$T4/host/node-no-current-run-log.log"
rc=0
grq_publish_host_log "$T4/host" no-current-run-log "$T4/repo/docs/H1/node-4242.log" "$NOW" || rc=$?
check_eq "explicit logless heartbeat returns rc 2" "2" "$rc"
check_absent "logless heartbeat removes the previous publication" "$T4/repo/docs/H1/node-4242.log"

echo "5. An expired source is not published"
T5="$WORK_DIR/t5"
mkdir -p "$T5/host" "$T5/repo/docs/H1"
printf 'old run\n' > "$T5/host/node-4242.log"
set_mtime "$T5/host/node-4242.log" $((NOW - 800000))
DEST5="$T5/repo/docs/H1/node-4242.log"
rc=0
grq_publish_host_log "$T5/host" 4242 "$DEST5" "$NOW" >/dev/null 2>"$T5/err" || rc=$?
check_eq "expired source returns rc 3" "3" "$rc"
check_absent "nothing is published when there is no destination" "$DEST5"
check_grep "warning says the log is more than seven days old" "more than seven days ago; not published" "$T5/err"

printf 'headerless\n' > "$DEST5"
rc=0
grq_publish_host_log "$T5/host" 4242 "$DEST5" "$NOW" >/dev/null 2>"$T5/err" || rc=$?
check_eq "headerless destination still gives rc 3" "3" "$rc"
check_absent "headerless destination is removed" "$DEST5"
check_grep "removal is reported on stderr" "Removed stale published log $DEST5" "$T5/err"

printf '%s\nnewer run\n' "$FRESH_HEADER" > "$DEST5"
cp "$DEST5" "$T5/fresh-dest"
rc=0
grq_publish_host_log "$T5/host" 4242 "$DEST5" "$NOW" >/dev/null 2>&1 || rc=$?
check_eq "fresh-header destination still gives rc 3" "3" "$rc"
check_same "destination with a fresh header is kept" "$T5/fresh-dest" "$DEST5"

printf '[grq-log source_ts=%s source_utc=2026-11-26T13:33:20Z source=node-4242.log]\nold\n' "$OLD_TS" > "$DEST5"
rc=0
grq_publish_host_log "$T5/host" 4242 "$DEST5" "$NOW" >/dev/null 2>&1 || rc=$?
check_absent "destination with an expired header is removed" "$DEST5"
echo ""

echo "6. A future source mtime is clamped to now"
T6="$WORK_DIR/t6"
mkdir -p "$T6/host" "$T6/repo"
printf 'clock skew\n' > "$T6/host/node-4242.log"
set_mtime "$T6/host/node-4242.log" $((NOW + 7200))
rc=0
grq_publish_host_log "$T6/host" 4242 "$T6/repo/docs/H1/node-4242.log" "$NOW" >/dev/null 2>&1 || rc=$?
check_eq "future source publishes with rc 0" "0" "$rc"
check_eq "header ts is clamped to now" \
    "[grq-log source_ts=1796500000 source_utc=2026-12-05T19:46:40Z source=node-4242.log]" \
    "$(head -n 1 "$T6/repo/docs/H1/node-4242.log")"
echo ""

echo "7. Dormant host and task logs are pruned without a heartbeat"
T7="$WORK_DIR/t7"
init_repo "$T7"
mkdir -p "$T7/docs/H1" "$T7/docs/logs/T" "$T7/docs/logs/T2" "$T7/docs/host-status"
grq_log_header_line "$OLD_TS" node-a.log > "$T7/docs/H1/node-a.log"
echo "body a" >> "$T7/docs/H1/node-a.log"
grq_log_header_line "$FRESH_TS" node-b.log > "$T7/docs/H1/node-b.log"
echo "body b" >> "$T7/docs/H1/node-b.log"
echo "task a" > "$T7/docs/logs/T/20261120-000000.log"
echo "task b" > "$T7/docs/logs/T2/20261204-120000.log"
echo '{"host":"H1"}' > "$T7/docs/host-status/H1.json"
echo '{"hosts":[]}' > "$T7/docs/index.json"
cp "$T7/docs/host-status/H1.json" "$WORK_DIR/t7-h1.json"
cp "$T7/docs/index.json" "$WORK_DIR/t7-index.json"
commit_at "$T7" "$FRESH_TS" "Fixture"
rc=0
grq_prune_expired_logs "$T7" "$NOW" > "$WORK_DIR/t7.out" 2> "$WORK_DIR/t7.err" || rc=$?
check_eq "prune returns 0" "0" "$rc"
check_absent "expired host log (header ts 2026-11-26) is removed" "$T7/docs/H1/node-a.log"
check_present "fresh host log (header ts 2026-12-04) is kept" "$T7/docs/H1/node-b.log"
check_absent "expired task log (name 2026-11-20) is removed" "$T7/docs/logs/T/20261120-000000.log"
check_absent "empty task directory docs/logs/T is removed" "$T7/docs/logs/T"
check_present "fresh task log (name 2026-12-04) is kept" "$T7/docs/logs/T2/20261204-120000.log"
check_same "docs/host-status JSON is byte-identical" "$WORK_DIR/t7-h1.json" "$T7/docs/host-status/H1.json"
check_same "docs/index.json is byte-identical" "$WORK_DIR/t7-index.json" "$T7/docs/index.json"
check_grep "expired host log is reported as pruned" "Pruned docs/H1/node-a.log (written 2026-11-26T13:33:20Z)" "$WORK_DIR/t7.out"
check_eq "summary line counts pruned, kept and unknown" \
    "Log retention: pruned 2, kept 2, unknown age 0" "$(tail -n 1 "$WORK_DIR/t7.out")"
echo ""

echo "8. Legacy logs use the last content-changing commit, never checkout mtime"
T8="$WORK_DIR/t8"
init_repo "$T8"
mkdir -p "$T8/docs/H2" "$T8/docs/H4"
echo "headerless c" > "$T8/docs/H2/node-c.log"
commit_at "$T8" 1795500000 "Add H2 log"
echo "notes" > "$T8/docs/notes.txt"
commit_at "$T8" "$FRESH_TS" "Unrelated change"
echo "headerless d" > "$T8/docs/H4/node-d.log"
commit_at "$T8" "$FRESH_TS" "Add H4 log"
# A fresh filesystem mtime, as a checkout would leave behind.
set_mtime "$T8/docs/H2/node-c.log" $((NOW - 60))
set_mtime "$T8/docs/H4/node-d.log" 1795500000
check_eq "legacy ts is the last content-changing commit (not mtime)" \
    "1795500000" "$(grq_legacy_log_ts "$T8" docs/H2/node-c.log)"
rc=0
grq_prune_expired_logs "$T8" "$NOW" > "$WORK_DIR/t8.out" 2>&1 || rc=$?
check_eq "prune returns 0" "0" "$rc"
check_absent "headerless log with an old last-change commit is pruned" "$T8/docs/H2/node-c.log"
check_present "headerless log whose last change is recent is kept" "$T8/docs/H4/node-d.log"
check_eq "summary counts one pruned and one kept" \
    "Log retention: pruned 1, kept 1, unknown age 0" "$(tail -n 1 "$WORK_DIR/t8.out")"
echo ""

echo "9. A shallow clone reports legacy logs as unknown"
T9="$WORK_DIR/t9"
init_repo "$T9/src"
mkdir -p "$T9/src/docs/H2"
echo "headerless c" > "$T9/src/docs/H2/node-c.log"
commit_at "$T9/src" 1795500000 "Add H2 log"
echo "notes" > "$T9/src/docs/notes.txt"
commit_at "$T9/src" "$FRESH_TS" "Unrelated change"
git clone -q --depth 1 "file://$T9/src" "$T9/shallow"
check_rc "legacy ts is unknown in a shallow clone" 1 grq_legacy_log_ts "$T9/shallow" docs/H2/node-c.log
rc=0
grq_prune_expired_logs "$T9/shallow" "$NOW" > "$WORK_DIR/t9.out" 2> "$WORK_DIR/t9.err" || rc=$?
check_eq "prune returns 0" "0" "$rc"
check_grep "unknown age is warned about on stderr" \
    "cannot determine when docs/H2/node-c.log was written; kept (not checked)" "$WORK_DIR/t9.err"
check_present "shallow legacy log is kept" "$T9/shallow/docs/H2/node-c.log"
check_eq "summary counts one unknown" \
    "Log retention: pruned 0, kept 0, unknown age 1" "$(tail -n 1 "$WORK_DIR/t9.out")"
echo ""

echo "10. Dead log references are cleared, live ones kept"
T10="$WORK_DIR/t10"
init_repo "$T10"
mkdir -p "$T10/docs/logs/Q" "$T10/docs/hosts" "$T10/docs/feeds"
echo "live" > "$T10/docs/logs/Q/live.log"
cat > "$T10/docs/repos.json" <<'JSON'
{"repos":[
 {"name":"Dead","last_failure_log":"logs/Q/gone.log","last_failure_ts":"2026-12-01T00:00:00Z","last_failure_exit_code":2,"last_failure_message":"boom"},
 {"name":"Live","last_failure_log":"logs/Q/live.log","last_failure_ts":"2026-12-02T00:00:00Z","last_failure_exit_code":1,"last_failure_message":"ok"},
 {"name":"Escape","last_failure_log":"../etc/passwd"},
 {"name":"Numeric","last_failure_log":7}
]}
JSON
cat > "$T10/docs/hosts/X.json" <<'JSON'
{"host":"X","last_failure_log":"logs/Q/nope.log","last_failure_ts":"2026-12-01T00:00:00Z"}
JSON
cat > "$T10/docs/hosts/Y.json" <<'JSON'
{"host":"Y","last_failure_log":"logs/Q/live.log"}
JSON
cat > "$T10/docs/feeds/D.json" <<'JSON'
{"feeds":{"main":{"log":"logs/Q/gone.log","url":"https://example.invalid/feed"},"aux":{"log":"logs/Q/live.log","url":"https://example.invalid/aux"}}}
JSON
cp "$T10/docs/hosts/Y.json" "$WORK_DIR/t10-y.json"
rc=0
grq_clear_dead_log_refs "$T10" > "$WORK_DIR/t10.out" 2>&1 || rc=$?
check_eq "clearing dead references returns 0" "0" "$rc"
check_eq "dead repo ref is removed" "false" "$(jq -r '.repos[0] | has("last_failure_log")' "$T10/docs/repos.json")"
check_eq "other failure fields of the dead entry are unchanged" \
    "2026-12-01T00:00:00Z|2|boom" \
    "$(jq -r '.repos[0] | "\(.last_failure_ts)|\(.last_failure_exit_code)|\(.last_failure_message)"' "$T10/docs/repos.json")"
check_eq "live repo ref is kept" "logs/Q/live.log" "$(jq -r '.repos[1].last_failure_log' "$T10/docs/repos.json")"
check_eq "traversal ref is removed" "false" "$(jq -r '.repos[2] | has("last_failure_log")' "$T10/docs/repos.json")"
check_eq "non-string ref is removed" "false" "$(jq -r '.repos[3] | has("last_failure_log")' "$T10/docs/repos.json")"
check_eq "dead host ref is removed" "false" "$(jq -r 'has("last_failure_log")' "$T10/docs/hosts/X.json")"
check_eq "other host fields are kept" "2026-12-01T00:00:00Z" "$(jq -r '.last_failure_ts' "$T10/docs/hosts/X.json")"
check_eq "dead feed log is removed" "false" "$(jq -r '.feeds.main | has("log")' "$T10/docs/feeds/D.json")"
check_eq "feed url is kept" "https://example.invalid/feed" "$(jq -r '.feeds.main.url' "$T10/docs/feeds/D.json")"
check_eq "live feed log is kept" "logs/Q/live.log" "$(jq -r '.feeds.aux.log' "$T10/docs/feeds/D.json")"
check_same "file with no dead refs stays byte-identical" "$WORK_DIR/t10-y.json" "$T10/docs/hosts/Y.json"
check_grep "removal is reported" "Cleared dead log reference logs/Q/gone.log in docs/repos.json" "$WORK_DIR/t10.out"
echo ""

echo "11. A concurrent host write is never deleted by the prune"
T11="$WORK_DIR/t11"
mkdir -p "$T11"
git init -q --bare "$T11/remote.git"
git -C "$T11/remote.git" symbolic-ref HEAD refs/heads/main
init_repo "$T11/seed"
git -C "$T11/seed" symbolic-ref HEAD refs/heads/main
mkdir -p "$T11/seed/docs/H3"
grq_log_header_line "$OLD_TS" node-z.log > "$T11/seed/docs/H3/node-z.log"
echo "old body" >> "$T11/seed/docs/H3/node-z.log"
commit_at "$T11/seed" "$FRESH_TS" "Seed H3 log"
git -C "$T11/seed" push -q "$T11/remote.git" main
git clone -q "$T11/remote.git" "$T11/A"
git clone -q "$T11/remote.git" "$T11/B"
git -C "$T11/A" config user.name "Pruner"
git -C "$T11/A" config user.email "pruner@example.invalid"
git -C "$T11/B" config user.name "Other Host"
git -C "$T11/B" config user.email "other@example.invalid"
# Once, just before A pushes its prune, host B republishes node-z.log fresh.
cat > "$T11/A/.git/hooks/pre-push" <<HOOK
#!/bin/bash
marker="$T11/hook-ran"
if [ -e "\$marker" ]; then
    exit 0
fi
: > "\$marker"
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE
cd "$T11/B" || exit 0
printf '[grq-log source_ts=1796385600 source_utc=2026-12-04T12:00:00Z source=node-z.log]\nfresh body\n' > docs/H3/node-z.log
git add docs/H3/node-z.log
git commit -q -m "Host H3 republished"
git push -q origin HEAD:main
exit 0
HOOK
chmod +x "$T11/A/.git/hooks/pre-push"
rc=0
grq_prune_logs_and_push "$T11/A" "$NOW" 3 > "$WORK_DIR/t11.out" 2> "$WORK_DIR/t11.err" || rc=$?
check_eq "prune pushes after a retry and returns 0" "0" "$rc"
check_present "pre-push hook ran (host B wrote in between)" "$T11/hook-ran"
git -C "$T11/remote.git" show main:docs/H3/node-z.log > "$T11/remote-node-z.log"
check_eq "remote node-z.log still exists with the fresh header" \
    "[grq-log source_ts=1796385600 source_utc=2026-12-04T12:00:00Z source=node-z.log]" \
    "$(head -n 1 "$T11/remote-node-z.log")"
check_eq "clone A branch equals origin" \
    "$(git -C "$T11/A" rev-parse origin/main)" "$(git -C "$T11/A" rev-parse HEAD)"
echo ""

echo "12. No network: bounded attempts, nothing changed locally"
T12="$WORK_DIR/t12"
git clone -q "$T11/remote.git" "$T12/C"
git -C "$T12/C" remote set-url origin "$T12/nowhere.git"
BEFORE12=$(git -C "$T12/C" rev-parse HEAD)
rc=0
grq_prune_logs_and_push "$T12/C" "$NOW" 2 > "$WORK_DIR/t12.out" 2> "$WORK_DIR/t12.err" || rc=$?
check_grep "reports the bounded failure" "ERROR: log prune not pushed after 2 attempts" "$WORK_DIR/t12.err"
if [ "$rc" -ne 0 ]; then
    pass_test "returns non-zero when origin is unreachable"
else
    fail_test "returned 0 with no network"
fi
check_eq "local branch HEAD is unchanged" "$BEFORE12" "$(git -C "$T12/C" rev-parse HEAD)"
check_eq "tracked tree is clean" "" "$(git -C "$T12/C" status --porcelain --untracked-files=no)"
echo ""

echo "13. Refusals leave the repository alone"
T13="$WORK_DIR/t13"
git clone -q "$T11/remote.git" "$T13/D"
git -C "$T13/D" config user.name "Refusal Test"
git -C "$T13/D" config user.email "refusal@example.invalid"
printf 'local edit\n' >> "$T13/D/docs/H3/node-z.log"
cp "$T13/D/docs/H3/node-z.log" "$T13/edited"
rc=0
grq_prune_logs_and_push "$T13/D" "$NOW" 3 >/dev/null 2>"$T13/d.err" || rc=$?
check_eq "tracked local modification returns 1" "1" "$rc"
check_same "tracked local modification is left untouched" "$T13/edited" "$T13/D/docs/H3/node-z.log"
check_grep "warning names the local changes" "tracked files have local changes" "$T13/d.err"

git clone -q "$T11/remote.git" "$T13/E"
git -C "$T13/E" config user.name "Refusal Test"
git -C "$T13/E" config user.email "refusal@example.invalid"
git -C "$T13/E" commit -q --allow-empty -m "Local only"
BEFORE13=$(git -C "$T13/E" rev-parse HEAD)
rc=0
grq_prune_logs_and_push "$T13/E" "$NOW" 3 >/dev/null 2>&1 || rc=$?
check_eq "unpushed local commit returns 1" "1" "$rc"
check_eq "unpushed local commit is still HEAD" "$BEFORE13" "$(git -C "$T13/E" rev-parse HEAD)"
echo ""

echo "14. Daily gating"
T14="$WORK_DIR/t14"
init_repo "$T14/repo"
STAMP="$T14/state/log-prune.stamp"
mkdir -p "$T14/repo/docs/H6"
grq_log_header_line 1795800000 node-e.log > "$T14/repo/docs/H6/node-e.log"
rc=0
grq_run_daily_log_prune "$T14/repo" "$STAMP" "$NOW" true >/dev/null 2>&1 || rc=$?
check_eq "first run returns 0" "0" "$rc"
check_absent "first run prunes the expired log" "$T14/repo/docs/H6/node-e.log"
check_eq "first run writes the stamp" "$NOW" "$(cat "$STAMP")"

grq_log_header_line 1795800000 node-f.log > "$T14/repo/docs/H6/node-f.log"
rc=0
grq_run_daily_log_prune "$T14/repo" "$STAMP" $((NOW + 3600)) true > "$T14/second.out" 2>&1 || rc=$?
check_eq "run an hour later returns 0" "0" "$rc"
check_present "run an hour later does nothing (log still there)" "$T14/repo/docs/H6/node-f.log"
check_eq "run an hour later leaves the stamp alone" "$NOW" "$(cat "$STAMP")"

rc=0
grq_run_daily_log_prune "$T14/repo" "$STAMP" $((NOW + 86400)) true > "$T14/third.out" 2>&1 || rc=$?
check_eq "run a day later returns 0" "0" "$rc"
check_absent "run a day later prunes the log" "$T14/repo/docs/H6/node-f.log"
check_eq "run a day later records the new stamp" "$((NOW + 86400))" "$(cat "$STAMP")"

check_rc "a stamp recorded 100 seconds ago is not due" 1 grq_log_prune_due "$STAMP" $((NOW + 86400 + 100))
printf '%s\n' "1796600000" > "$STAMP"
check_rc "a future stamp counts as due" 0 grq_log_prune_due "$STAMP" "$NOW"
check_rc "a missing stamp counts as due" 0 grq_log_prune_due "$T14/state/none.stamp" "$NOW"
echo ""

echo "=================================================="
echo "Passed: $PASS_COUNT  Failed: $FAIL_COUNT"

if [ "$FAIL_COUNT" -gt 0 ]; then
    exit 1
fi
