#!/bin/bash
# Test for Issue #246: a heartbeat push whose rebase conflicts on the shared
# per-host document must never leave the clone mid-rebase on a detached HEAD.
#
# Each heartbeat runs the real main -> git pull --rebase -> update_json ->
# publish_user_log -> commit_and_push path (lifted out of run.sh by
# health-harness.sh). A git wrapper on rocket's PATH pushes a rival heartbeat
# for sloth (another user on the same host) just before rocket's push, so the
# push is rejected and the rebase conflicts on docs/host-status/TEST-HOST.json.
#
# No `set -e`: every step's status is checked explicitly so a failing step is
# reported as a FAIL line, not as a silent abort.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
# Consumed by health-harness.sh (sourced below), so export it: shellcheck is
# run without --external-sources in CI and cannot see that cross-file use.
export RUN_SH="$REPO_ROOT/run.sh"
GIT_RETRY_LIB="$REPO_ROOT/helpers/git-retry.sh"
LOG_TAIL_LIB="$REPO_ROOT/helpers/log-tail.sh"
LOG_RETENTION_LIB="$REPO_ROOT/helpers/log-retention.sh"

# shellcheck disable=SC1091
. "$SCRIPT_DIR/health-harness.sh"

echo "Testing Issue #246: heartbeat push rebase conflict"
echo "=================================================="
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

# check_eq <description> <actual> <expected>
check_eq() {
    if [ "$2" = "$3" ]; then
        pass_test "$1"
    else
        fail_test "$1 (expected '$3', got '$2')"
    fi
}

# check_ne <description> <actual> <unexpected>
check_ne() {
    if [ "$2" != "$3" ]; then
        pass_test "$1"
    else
        fail_test "$1 (got '$2')"
    fi
}

# check_contains <description> <text> <needle>   (fixed string, whole text)
check_contains() {
    if printf '%s\n' "$2" | grep -Fq -- "$3"; then
        pass_test "$1"
    else
        fail_test "$1 (missing '$3')"
    fi
}

# check_absent <description> <text> <needle>
check_absent() {
    if printf '%s\n' "$2" | grep -Fq -- "$3"; then
        fail_test "$1 (unexpected '$3')"
    else
        pass_test "$1"
    fi
}

# check_matches <description> <text> <extended regex>
check_matches() {
    if printf '%s\n' "$2" | grep -Eq -- "$3"; then
        pass_test "$1"
    else
        fail_test "$1 (no line matching '$3')"
    fi
}

# Fields of the Develop copy of the shared document on a remote.
# remote_doc_field <remote.git> <jq filter>
remote_doc_field() {
    git --git-dir="$1" show "Develop:${DOC_PATH}" 2>/dev/null | jq -r "$2" 2>/dev/null
}

# True when <remote.git>'s Develop has <path> containing the exact line <line>.
remote_log_has_line() {
    git --git-dir="$1" show "Develop:$2" 2>/dev/null | grep -Fxq -- "$3"
}

# Which rebase state directories exist in a clone, space separated.
rebase_dirs() {
    local d out=""
    for d in rebase-merge rebase-apply; do
        if [ -d "$1/.git/$d" ]; then
            out="$out $d"
        fi
    done
    printf '%s' "${out# }"
}

# The clone is back on Develop, with no rebase, at the remote tip, clean.
# check_settled <label> <clone> <remote.git>
check_settled() {
    local label="$1" clone="$2" remote="$3" branch head tip status
    branch=$(git -C "$clone" symbolic-ref --short -q HEAD 2>/dev/null)
    check_eq "$label: clone is on Develop" "$branch" "Develop"
    check_eq "$label: no rebase in progress" "$(rebase_dirs "$clone")" ""
    head=$(git -C "$clone" rev-parse HEAD 2>/dev/null)
    tip=$(git --git-dir="$remote" rev-parse Develop 2>/dev/null)
    check_eq "$label: clone HEAD is the remote Develop tip" "$head" "$tip"
    status=$(git -C "$clone" status --porcelain 2>/dev/null)
    check_eq "$label: working tree clean" "$status" ""
}

# Timeout for every heartbeat run, when a timeout binary exists (macOS may
# only have gtimeout, or neither).
TIMEOUT_BIN=$(command -v timeout 2>/dev/null || command -v gtimeout 2>/dev/null || true)
run_bounded() {
    if [ -n "$TIMEOUT_BIN" ]; then
        "$TIMEOUT_BIN" 300 "$@"
    else
        "$@"
    fi
}

# Create a temporary directory to work in
WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT

# Isolate git from the host's configuration, and give commits an identity
# (the fixtures and commit_and_push both commit; CI has no Git identity).
export GIT_AUTHOR_NAME="Test"
export GIT_AUTHOR_EMAIL="test@example.com"
export GIT_COMMITTER_NAME="Test"
export GIT_COMMITTER_EMAIL="test@example.com"
export GIT_CONFIG_GLOBAL=/dev/null
export GIT_CONFIG_NOSYSTEM=1

REAL_GIT=$(command -v git)
REAL_PATH="$PATH"
export REAL_PATH REAL_GIT
DOC_PATH="docs/host-status/TEST-HOST.json"

# Timestamps. Log files are written now, so heartbeats use the real clock:
# publish_user_log refuses a log last written more than seven days before
# CURRENT_TS.
BASE_TS=$(date +%s)
OLD_ROCKET_TS=$((BASE_TS - 1000))
OLD_SLOTH_TS=$((BASE_TS - 900))
ROCKET_TS=$BASE_TS
SLOTH_TS_BASE=$((BASE_TS + 100))   # sloth's rival run n uses SLOTH_TS_BASE + 100*n
SLOTH_TS_1=$((BASE_TS + 200))
SLOTH_TS_2=$((BASE_TS + 300))
OTHER_HOST_TS=$((BASE_TS + 200))
PRUNE_STAMP=$((BASE_TS - 60))      # keeps the daily log prune out of these runs
export SLOTH_TS_BASE

ROCKET_LOG_LINE="rocket-246 distinctive node log line"
SLOTH_LOG_LINE="sloth-246 distinctive node log line"
CONFLICT_INFO="Info: re-applied this host's heartbeat onto origin/Develop"

# --- Harness: the real writer and push path, built once -------------------

HARNESS_DIR="$WORK_DIR/harness"
export HARNESS_DIR
mkdir -p "$HARNESS_DIR"
# Written unquoted so the absolute paths are baked in; the harness's own
# variables are escaped (\$) so they expand when the harness runs.
FINAL_CALL_FILE="$WORK_DIR/final-call.sh"
cat > "$FINAL_CALL_FILE" << FINAL_EOF
BASE_DIR="\$PWD"
NO_GIT=false
USER_SLUG="\$USER_KEY"
. '$GIT_RETRY_LIB'
. '$LOG_TAIL_LIB'
. '$LOG_RETENTION_LIB'
eval "\$(sed -n '/^reapply_heartbeat()/,/^}/p' '$RUN_SH')"
eval "\$(sed -n '/^commit_and_push()/,/^}/p' '$RUN_SH')"
eval "\$(sed -n '/^main()/,/^}/p' '$RUN_SH')"
main
FINAL_EOF
if ! build_health_harness "$HARNESS_DIR" "$(cat "$FINAL_CALL_FILE")"; then
    echo "ERROR: could not build the health harness"
    exit 2
fi

# --- Test doubles ----------------------------------------------------------

BIN_DIR="$WORK_DIR/bin"
RIVAL_DIR="$WORK_DIR/rivals"
mkdir -p "$BIN_DIR" "$RIVAL_DIR"

# git wrapper for rocket only. On the counted push it first runs a rival
# (GIT_WRAP_RIVAL, given the push count) while GIT_WRAP_RIVAL_PUSHES allows,
# then fails with a DNS error once the count passes GIT_WRAP_FAIL_AFTER. The
# first GIT_WRAP_FAIL_REBASE calls of `rebase --abort` or `rebase --quit` (counted
# in GIT_WRAP_REBASE_COUNT) fail with a lock error. Every other call goes to
# the real git.
cat > "$BIN_DIR/git" << 'WRAPPER_EOF'
#!/bin/bash
if [ "${1:-}" = push ]; then
    count=$(cat "$GIT_WRAP_COUNT" 2>/dev/null || echo 0)
    count=$((count + 1))
    echo "$count" > "$GIT_WRAP_COUNT"
    if [ "$count" -le "${GIT_WRAP_RIVAL_PUSHES:-0}" ]; then
        "$GIT_WRAP_RIVAL" "$count" >> "$GIT_WRAP_RIVAL_LOG" 2>&1 </dev/null || true
    fi
    if [ -n "${GIT_WRAP_FAIL_AFTER:-}" ] && [ "$count" -gt "$GIT_WRAP_FAIL_AFTER" ]; then
        echo "fatal: unable to access 'https://github.com/x/': Could not resolve host: github.com" >&2
        exit 128
    fi
fi
if [ "${1:-}" = rebase ] && { [ "${2:-}" = --abort ] || [ "${2:-}" = --quit ]; }; then
    rcount=$(cat "$GIT_WRAP_REBASE_COUNT" 2>/dev/null || echo 0)
    if [ "$rcount" -lt "${GIT_WRAP_FAIL_REBASE:-0}" ]; then
        echo "$((rcount + 1))" > "$GIT_WRAP_REBASE_COUNT"
        echo "fatal: Unable to create '.git/index.lock': File exists." >&2
        exit 1
    fi
fi
exec "$GIT_WRAP_REAL" "$@"
WRAPPER_EOF
chmod +x "$BIN_DIR/git"

# Rival: sloth's real heartbeat, in sloth's clone, with the real PATH.
cat > "$RIVAL_DIR/sloth-heartbeat" << 'RIVAL_EOF'
#!/bin/bash
PATH="$REAL_PATH"
export PATH
cd "$SLOTH_CLONE" || exit 1
env -u NODE_PID HOME="$SLOTH_HOME" HOSTNAME=TEST-HOST USER_KEY=sloth \
    CURRENT_TS=$((SLOTH_TS_BASE + 100 * $1)) FORCE_UPDATE=true \
    GRQ_PUSH_RETRY_DELAYS_OVERRIDE=0 GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 \
    bash "$HARNESS_DIR/test_harness.sh" </dev/null
RIVAL_EOF
chmod +x "$RIVAL_DIR/sloth-heartbeat"

# Rival: another host's document written under TEST-HOST's filename, with the
# heart_beat_ts lines changed, so rocket's regenerated heartbeat cannot apply.
cat > "$RIVAL_DIR/other-host" << 'RIVAL_EOF'
#!/bin/bash
PATH="$REAL_PATH"
export PATH
cd "$SLOTH_CLONE" || exit 1
doc=docs/host-status/TEST-HOST.json
jq --argjson ts "$OTHER_HOST_TS" \
    '.host = "OTHER-HOST" | .heart_beat_ts = $ts | .users.sloth.heart_beat_ts = $ts' \
    "$doc" > "$doc.tmp" && mv "$doc.tmp" "$doc" || exit 1
git add docs/ && git commit -qm "Rival: OTHER-HOST heartbeat" && git push -q origin Develop
RIVAL_EOF
chmod +x "$RIVAL_DIR/other-host"

SLOTH_RIVAL="$RIVAL_DIR/sloth-heartbeat"
OTHER_RIVAL="$RIVAL_DIR/other-host"

# --- Fixtures --------------------------------------------------------------

# A bare remote seeded with the shared host document (rocket and sloth
# recorded, older timestamps, location kept by hand), and two clones.
make_fixture() {
    local dir="$1" seed="$1/seed" user
    mkdir -p "$dir/home-rocket/logs" "$dir/home-sloth/logs" || return 1
    printf '%s\n' "$ROCKET_LOG_LINE" > "$dir/home-rocket/logs/node.log" || return 1
    printf '%s\n' "$SLOTH_LOG_LINE" > "$dir/home-sloth/logs/node.log" || return 1
    git init -q --bare --initial-branch=Develop "$dir/remote.git" || return 1
    git clone -q "$dir/remote.git" "$seed" >/dev/null 2>&1 || return 1
    (
        cd "$seed" || exit 1
        printf '.*\n!.gitignore\n' > .gitignore || exit 1
        mkdir -p docs/host-status || exit 1
        jq -n --argjson r "$OLD_ROCKET_TS" --argjson s "$OLD_SLOTH_TS" '{
            host: "TEST-HOST",
            location: "Newport Office",
            heart_beat_ts: ([$r, $s] | max),
            user_count: 2,
            users: {
                rocket: {heart_beat_ts: $r, version: "1.1.37"},
                sloth: {heart_beat_ts: $s, version: "1.1.37"}
            }
        }' > "$DOC_PATH" || exit 1
        # The manifest exactly as update_host_manifest renders it, so a
        # heartbeat does not rewrite it.
        printf '%s\n' TEST-HOST | jq -R . | jq -s '{hosts: .}' > docs/host-status/index.json || exit 1
        git add .gitignore docs && git commit -qm "Seed host status" && git push -q origin Develop
    ) >/dev/null 2>&1 || return 1
    rm -rf "$seed"
    for user in rocket sloth; do
        git clone -q "$dir/remote.git" "$dir/$user" >/dev/null 2>&1 || return 1
        mkdir -p "$dir/$user/.health-state" || return 1
        printf '%s\n' "$PRUNE_STAMP" > "$dir/$user/.health-state/log-prune-ts" || return 1
    done
    return 0
}

# A clone stuck in a real conflicted rebase on Develop: $dir/stuck has a
# detached HEAD and .git/rebase-merge, and f.txt is unmerged.
make_stuck_clone() {
    local dir="$1"
    git init -q --bare --initial-branch=Develop "$dir/remote.git" || return 1
    git clone -q "$dir/remote.git" "$dir/seed" >/dev/null 2>&1 || return 1
    (cd "$dir/seed" && printf 'base\n' > f.txt && git add f.txt && git commit -qm base && git push -q origin Develop) >/dev/null 2>&1 || return 1
    git clone -q "$dir/remote.git" "$dir/stuck" >/dev/null 2>&1 || return 1
    git clone -q "$dir/remote.git" "$dir/other" >/dev/null 2>&1 || return 1
    (cd "$dir/other" && printf 'remote\n' > f.txt && git commit -qam remote && git push -q origin Develop) >/dev/null 2>&1 || return 1
    (cd "$dir/stuck" && printf 'local\n' > f.txt && git commit -qam local) >/dev/null 2>&1 || return 1
    # Expected to fail with a conflict: that is what leaves the rebase behind.
    (cd "$dir/stuck" && git pull -q --rebase) >/dev/null 2>&1
    return 0
}

# Run one user's real heartbeat in its clone.
# run_heartbeat <clone> <home> <user> <ts> <PATH> [NAME=value ...]
# Prints the output; returns the run's exit status.
run_heartbeat() {
    local clone="$1" home="$2" user="$3" ts="$4" path="$5"
    shift 5
    (
        cd "$clone" || exit 1
        run_bounded env -u NODE_PID HOME="$home" PATH="$path" HOSTNAME=TEST-HOST \
            USER_KEY="$user" CURRENT_TS="$ts" FORCE_UPDATE=true \
            GRQ_PUSH_RETRY_DELAYS_OVERRIDE=0 GIT_CONFIG_GLOBAL=/dev/null \
            GIT_CONFIG_NOSYSTEM=1 "$@" bash "$HARNESS_DIR/test_harness.sh" </dev/null 2>&1
    )
}

# Run rocket's heartbeat in scenario dir $1 with the git wrapper armed.
# $2 rival script, $3 rival pushes, $4 fail-after push count ("" for none),
# $5 rebase abort/quit calls to fail ("" for none).
run_rocket() {
    local s="$1" rival="$2" rival_pushes="$3" fail_after="$4" fail_rebase="$5"
    echo 0 > "$s/push-count"
    echo 0 > "$s/rebase-count"
    run_heartbeat "$s/rocket" "$s/home-rocket" rocket "$ROCKET_TS" "$BIN_DIR:$REAL_PATH" \
        GIT_WRAP_REAL="$REAL_GIT" GIT_WRAP_COUNT="$s/push-count" \
        GIT_WRAP_RIVAL="$rival" GIT_WRAP_RIVAL_PUSHES="$rival_pushes" \
        GIT_WRAP_RIVAL_LOG="$s/rival.log" GIT_WRAP_FAIL_AFTER="$fail_after" \
        GIT_WRAP_REBASE_COUNT="$s/rebase-count" GIT_WRAP_FAIL_REBASE="$fail_rebase" \
        SLOTH_CLONE="$s/sloth" SLOTH_HOME="$s/home-sloth" OTHER_HOST_TS="$OTHER_HOST_TS"
}

# --- Scenario 1: one rival push to the same host document -------------------

echo "Scenario 1: one concurrent push to the same host document"
S1="$WORK_DIR/s1"
make_fixture "$S1" || { echo "ERROR: fixture for scenario 1 failed"; exit 2; }
# An unrelated local commit that was never pushed: the conflict path must drop
# it and name it in the output.
(cd "$S1/rocket" && mkdir -p docs && printf 'unrelated\n' > docs/unpushed.txt \
    && git add docs/unpushed.txt && git commit -qm "Unrelated unpushed commit") >/dev/null 2>&1 \
    || { echo "ERROR: could not make the unrelated unpushed commit for scenario 1"; exit 2; }
OUT=$(run_rocket "$S1" "$SLOTH_RIVAL" 1 "")
RC=$?
check_eq "rocket exits 0" "$RC" "0"
check_contains "conflict was hit and the heartbeat re-applied (positive control)" "$OUT" "$CONFLICT_INFO"
check_matches "conflict lists the unrelated unpushed commit as dropped" "$OUT" \
    '^  [0-9a-f]+ Unrelated unpushed commit$'
check_contains "push accepted after the re-applied heartbeat" "$OUT" "Changes pushed to remote repository"
check_eq "remote: rocket's new heart_beat_ts" \
    "$(remote_doc_field "$S1/remote.git" '.users.rocket.heart_beat_ts')" "$ROCKET_TS"
check_eq "remote: sloth's new heart_beat_ts" \
    "$(remote_doc_field "$S1/remote.git" '.users.sloth.heart_beat_ts')" "$SLOTH_TS_1"
check_eq "remote: location kept" "$(remote_doc_field "$S1/remote.git" '.location')" "Newport Office"
check_eq "remote: both users kept" "$(remote_doc_field "$S1/remote.git" '.users | keys | join(",")')" "rocket,sloth"
if remote_log_has_line "$S1/remote.git" "docs/TEST-HOST/node-rocket.log" "$ROCKET_LOG_LINE"; then
    pass_test "remote: rocket's log published with its distinctive line"
else
    fail_test "remote: rocket's log missing its distinctive line"
fi
check_settled "scenario 1" "$S1/rocket" "$S1/remote.git"

# --- Scenario 2: conflicts on two successive attempts ------------------------

echo "Scenario 2: rival pushes land before each of rocket's first two pushes"
S2="$WORK_DIR/s2"
make_fixture "$S2" || { echo "ERROR: fixture for scenario 2 failed"; exit 2; }
OUT=$(run_rocket "$S2" "$SLOTH_RIVAL" 2 "")
RC=$?
check_eq "rocket exits 0" "$RC" "0"
check_contains "conflicts re-applied the heartbeat" "$OUT" "$CONFLICT_INFO"
check_eq "remote: rocket's new heart_beat_ts" \
    "$(remote_doc_field "$S2/remote.git" '.users.rocket.heart_beat_ts')" "$ROCKET_TS"
check_eq "remote: sloth's newest heart_beat_ts" \
    "$(remote_doc_field "$S2/remote.git" '.users.sloth.heart_beat_ts')" "$SLOTH_TS_2"
check_settled "scenario 2" "$S2/rocket" "$S2/remote.git"

# --- Scenario 3: conflict first, then every later push fails ------------------

echo "Scenario 3: conflict on the first push, then every later push fails"
S3="$WORK_DIR/s3"
make_fixture "$S3" || { echo "ERROR: fixture for scenario 3 failed"; exit 2; }
OUT=$(run_rocket "$S3" "$SLOTH_RIVAL" 1 1)
RC=$?
check_eq "rocket exits 1" "$RC" "1"
check_contains "conflict was hit and the heartbeat re-applied (positive control)" "$OUT" "$CONFLICT_INFO"
check_contains "failure reported after all attempts" "$OUT" "ERROR: Push failed after 5 attempts"
check_eq "remote: sloth's heart_beat_ts" \
    "$(remote_doc_field "$S3/remote.git" '.users.sloth.heart_beat_ts')" "$SLOTH_TS_1"
check_eq "remote: rocket's heart_beat_ts not advanced" \
    "$(remote_doc_field "$S3/remote.git" '.users.rocket.heart_beat_ts')" "$OLD_ROCKET_TS"
check_settled "scenario 3" "$S3/rocket" "$S3/remote.git"

# --- Scenario 4: the heartbeat cannot be regenerated after the conflict --------

echo "Scenario 4: the rival's document makes the regenerated heartbeat refuse"
S4="$WORK_DIR/s4"
make_fixture "$S4" || { echo "ERROR: fixture for scenario 4 failed"; exit 2; }
OUT=$(run_rocket "$S4" "$OTHER_RIVAL" 1 "")
RC=$?
check_eq "rocket exits 1" "$RC" "1"
check_contains "reports the heartbeat could not be regenerated" "$OUT" \
    "ERROR: Heartbeat could not be regenerated after a rebase conflict"
check_absent "does not report a push failure after all attempts" "$OUT" "Push failed after"
check_absent "does not report a successful push" "$OUT" "Changes pushed to remote repository"
check_eq "remote: the rival's host name is kept" "$(remote_doc_field "$S4/remote.git" '.host')" "OTHER-HOST"
check_settled "scenario 4" "$S4/rocket" "$S4/remote.git"

# --- Scenario 5: grq_recover_to_remote on a clone stuck mid-rebase -------------

echo "Scenario 5: grq_recover_to_remote on a clone stuck mid-rebase"
S5A="$WORK_DIR/s5a"
make_stuck_clone "$S5A" || { echo "ERROR: stuck-clone fixture (a) failed"; exit 2; }
check_eq "fixture: clone is mid-rebase" "$(rebase_dirs "$S5A/stuck")" "rebase-merge"
check_eq "fixture: clone has a detached HEAD" "$(git -C "$S5A/stuck" symbolic-ref --short -q HEAD 2>/dev/null)" ""

# shellcheck disable=SC1090
OUT=$(cd "$S5A/stuck" && . "$GIT_RETRY_LIB" && grq_recover_to_remote 2>&1)
RC=$?
check_eq "no argument: returns 1 on a detached HEAD" "$RC" "1"
check_contains "no argument: refuses with 'cannot recover detached HEAD'" "$OUT" "cannot recover detached HEAD"
check_eq "no argument: rebase still in progress" "$(rebase_dirs "$S5A/stuck")" "rebase-merge"

# shellcheck disable=SC1090
OUT=$(cd "$S5A/stuck" && . "$GIT_RETRY_LIB" && grq_recover_to_remote Develop 2>&1)
RC=$?
check_eq "Develop argument: returns 0" "$RC" "0"
check_settled "scenario 5 (abort works)" "$S5A/stuck" "$S5A/remote.git"

S5C="$WORK_DIR/s5c"
make_stuck_clone "$S5C" || { echo "ERROR: stuck-clone fixture (c) failed"; exit 2; }
# Damage the rebase state so `git rebase --abort` cannot work; --quit must.
rm -f "$S5C/stuck/.git/rebase-merge/head-name"
cp -R "$S5C/stuck" "$S5C/probe" || { echo "ERROR: could not copy the stuck clone"; exit 2; }
(cd "$S5C/probe" && git rebase --abort >/dev/null 2>&1)
ABORT_RC=$?
check_ne "fixture: git rebase --abort fails on the damaged state" "$ABORT_RC" "0"
check_eq "fixture: damaged clone is still mid-rebase" "$(rebase_dirs "$S5C/stuck")" "rebase-merge"

# shellcheck disable=SC1090
OUT=$(cd "$S5C/stuck" && . "$GIT_RETRY_LIB" && grq_recover_to_remote Develop 2>&1)
RC=$?
check_eq "abort-damaged, Develop argument: returns 0" "$RC" "0"
check_settled "scenario 5 (abort fails, --quit fallback)" "$S5C/stuck" "$S5C/remote.git"

# --- Scenario 6: the reset inside reapply_heartbeat fails -------------------

echo "Scenario 6: the reset after the conflict fails, commit_and_push repairs the clone"
S6="$WORK_DIR/s6"
make_fixture "$S6" || { echo "ERROR: fixture for scenario 6 failed"; exit 2; }
# The first two rebase --abort/--quit calls fail: the reset inside
# reapply_heartbeat gives up, and the final recovery's abort succeeds.
OUT=$(run_rocket "$S6" "$SLOTH_RIVAL" 1 "" 2)
RC=$?
check_eq "rocket exits 1" "$RC" "1"
check_contains "reports the clone could not be returned to Develop" "$OUT" \
    "could not return the clone to Develop at origin/Develop"
check_contains "reports the heartbeat could not be regenerated" "$OUT" \
    "ERROR: Heartbeat could not be regenerated after a rebase conflict"
check_absent "does not report a successful push" "$OUT" "Changes pushed to remote repository"
check_settled "scenario 6" "$S6/rocket" "$S6/remote.git"

# Summary
echo ""
echo "Results: $PASS_COUNT passed, $FAIL_COUNT failed"

if [ "$FAIL_COUNT" -gt 0 ]; then
    exit 1
fi
