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

echo ""
echo "==========================================================="
echo "Passed: $PASS_COUNT  Failed: $FAIL_COUNT"

if [ "$FAIL_COUNT" -gt 0 ]; then
    exit 1
fi

# --- Parity with helpers/log-retention.sh (added separately) ---
