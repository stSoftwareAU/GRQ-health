#!/bin/bash
# Test for Issue #221: published health logs older than seven days are never shown.
#
# tests/log-viewer-retention-check.js executes the real docs/log-retention.js and
# asserts on the retention rule the log viewer relies on: the seven-day boundary,
# the per-host header and failure-filename timestamps, header precedence, legacy
# headerless logs, and hostile path or body input.

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
DOCS_DIR="$ROOT_DIR/docs"
CHECKER="$SCRIPT_DIR/log-viewer-retention-check.js"
# shellcheck source=tests/find-deno.sh
source "$SCRIPT_DIR/find-deno.sh"

echo "Testing Issue #221: log viewer retention of published logs"
echo "==========================================================="
echo ""

PASS_COUNT=0
FAIL_COUNT=0

# Fail loud if the checker itself blows up rather than reporting zero results.
if ! OUTPUT="$("$DENO" run --allow-read="$DOCS_DIR,$SCRIPT_DIR" "$CHECKER" "$DOCS_DIR" < /dev/null)"; then
    echo "  FAIL: log-viewer-retention-check.js exited non-zero"
    echo "$OUTPUT"
    exit 1
fi

while IFS= read -r line; do
    case "$line" in
        TEST_RESULT:*)
            name="$(echo "$line" | cut -d: -f2)"
            result="$(echo "$line" | cut -d: -f3)"
            detail="$(echo "$line" | cut -d: -f4-)"
            if [ "$result" = "PASS" ]; then
                echo "  PASS: $name — $detail"
                PASS_COUNT=$((PASS_COUNT + 1))
            else
                echo "  FAIL: $name — $detail"
                FAIL_COUNT=$((FAIL_COUNT + 1))
            fi
            ;;
        *) [ -n "$line" ] && echo "  $line" ;;
    esac
done <<< "$OUTPUT"

if [ "$PASS_COUNT" -eq 0 ] && [ "$FAIL_COUNT" -eq 0 ]; then
    echo "  FAIL: checker reported no results"
    exit 1
fi

# --- Parity with helpers/log-retention.sh (added separately) ---
# The bash library and the browser script each carry the retention rule. These
# checks fail when the two disagree: on the retention period, on a published
# host log round trip, and on the failure-filename timestamp rule.

# shellcheck disable=SC1090,SC1091
. "$ROOT_DIR/helpers/log-tail.sh"
# shellcheck disable=SC1090,SC1091
. "$ROOT_DIR/helpers/log-retention.sh"

PARITY_TMP="$(mktemp -d)"
trap 'rm -rf "$PARITY_TMP"' EXIT

pass_check() {
    echo "  PASS: $1 — $2"
    PASS_COUNT=$((PASS_COUNT + 1))
}

fail_check() {
    echo "  FAIL: $1 — $2"
    FAIL_COUNT=$((FAIL_COUNT + 1))
}

# Loads docs/log-retention.js exactly as tests/log-viewer-retention-check.js does.
# Usage: run_js_probe <mode> [args...]   (run with the docs dir as the first script arg)
#   secs                       prints LOG_RETENTION_SECONDS
#   assess <file> <now> <out>  prints ts/source/expired for assessLog; writes its body to <out>
#   filename <name>...         prints failureLogTimestamp per name ("null" when it returns null)
JS_PROBE='
const [docsDir, mode, ...rest] = Deno.args;
const source = await Deno.readTextFile(`${docsDir}/log-retention.js`);
const moduleObj = { exports: {} };
new Function("module", source)(moduleObj);
const api = globalThis.GrqLogRetention;
if (mode === "secs") {
    console.log(String(api.LOG_RETENTION_SECONDS));
} else if (mode === "assess") {
    const [file, nowText, outFile] = rest;
    const text = await Deno.readTextFile(file);
    const a = api.assessLog("./H/node-u.log", text, Number(nowText));
    await Deno.writeTextFile(outFile, a.body);
    console.log(`ts=${a.ts === null ? "null" : a.ts} source=${a.source === null ? "null" : a.source} expired=${a.expired}`);
} else if (mode === "filename") {
    for (const name of rest) {
        const ts = api.failureLogTimestamp(name);
        console.log(ts === null ? "null" : String(ts));
    }
} else {
    console.error(`unknown mode ${mode}`);
    Deno.exit(2);
}
'

run_js_probe() {
    "$DENO" run --allow-read="$DOCS_DIR,$PARITY_TMP" --allow-write="$PARITY_TMP" - "$DOCS_DIR" "$@" <<< "$JS_PROBE"
}

# (a) The bash constant equals the JS constant.
bash_secs="$(grq_log_retention_secs)"
js_secs="$(run_js_probe secs)" || js_secs="probe-failed"
if [ "$bash_secs" = "$js_secs" ]; then
    pass_check "parity-retention-secs" "grq_log_retention_secs=$bash_secs matches LOG_RETENTION_SECONDS=$js_secs"
else
    fail_check "parity-retention-secs" "grq_log_retention_secs=$bash_secs but LOG_RETENTION_SECONDS=$js_secs"
fi

# (b) Producer round trip: publish with the real bash producer, then judge the
# published text with the JS assessLog.
SRC_DIR="$PARITY_TMP/src"
PUB_FILE="$PARITY_TMP/docs/H/node-u.log"
BODY_OUT="$PARITY_TMP/body-fresh.txt"
mkdir -p "$SRC_DIR"
printf 'line one\nline two\n' > "$SRC_DIR/node-4242.log"
perl -e 'utime($ARGV[0],$ARGV[0],$ARGV[1]) or die' 1796496400 "$SRC_DIR/node-4242.log"

pub_rc=0
grq_publish_host_log "$SRC_DIR" 4242 "$PUB_FILE" 1796500000 || pub_rc=$?
if [ "$pub_rc" -ne 0 ]; then
    fail_check "parity-round-trip" "grq_publish_host_log returned $pub_rc (expected 0)"
else
    fresh_out="$(run_js_probe assess "$PUB_FILE" 1796500000 "$BODY_OUT")" || fresh_out="probe-failed"
    if [ "$fresh_out" = "ts=1796496400 source=header expired=false" ] && cmp -s "$SRC_DIR/node-4242.log" "$BODY_OUT"; then
        pass_check "parity-round-trip" "published log judged ts=1796496400 source=header expired=false; body equals the source text"
    else
        body_state="differs"
        if cmp -s "$SRC_DIR/node-4242.log" "$BODY_OUT"; then body_state="equals"; fi
        fail_check "parity-round-trip" "JS said '$fresh_out' (expected 'ts=1796496400 source=header expired=false'); body $body_state the source text"
    fi

    expired_now=$((1796496400 + 604801))
    expired_out="$(run_js_probe assess "$PUB_FILE" "$expired_now" "$PARITY_TMP/body-expired.txt")" || expired_out="probe-failed"
    if [ "$expired_out" = "ts=1796496400 source=header expired=true" ]; then
        pass_check "parity-round-trip-expired" "now = ts + 604801 judged expired=true"
    else
        fail_check "parity-round-trip-expired" "JS said '$expired_out' at now=$expired_now (expected expired=true)"
    fi
fi

# (c) Failure-filename timestamps: bash (empty on failure) must equal JS (null -> empty).
filename_cases=(
    20261130-112326.log
    20240229-000000-2.log
    20000229-000000.log
    20230229-000000.log
    20261301-000000.log
    20261130-246000.log
    node-x.log
)
js_filename_out="$(run_js_probe filename "${filename_cases[@]}")" || js_filename_out=""
js_count=0
if [ -n "$js_filename_out" ]; then
    js_count="$(printf '%s\n' "$js_filename_out" | wc -l | tr -d '[:space:]')"
fi
if [ "$js_count" -ne "${#filename_cases[@]}" ]; then
    fail_check "parity-filename" "JS probe returned $js_count results for ${#filename_cases[@]} names"
fi
if [ -n "$js_filename_out" ]; then
    idx=0
    while IFS= read -r js_ts; do
        name="${filename_cases[$idx]}"
        if [ "$js_ts" = "null" ]; then js_ts=""; fi
        bash_ts="$(grq_failure_log_name_ts "$name")" || bash_ts=""
        if [ "$bash_ts" = "$js_ts" ]; then
            pass_check "parity-filename $name" "bash and JS agree: '${bash_ts:-null}'"
        else
            fail_check "parity-filename $name" "bash grq_failure_log_name_ts='${bash_ts:-null}' but JS failureLogTimestamp='${js_ts:-null}'"
        fi
        idx=$((idx + 1))
    done <<< "$js_filename_out"
fi

echo ""
echo "==========================================================="
echo "Passed: $PASS_COUNT  Failed: $FAIL_COUNT"

if [ "$FAIL_COUNT" -gt 0 ]; then
    exit 1
fi
