#!/bin/bash
# quality.sh picks the browser its JavaScript checks run in: $CHROMIUM_PATH, else
# the pinned copy, else a `chromium` on PATH. Runs the real quality.sh in a
# throwaway project whose only test prints what it was given.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

FAIL_COUNT=0

PROJECT="$TMP_DIR/project"
mkdir -p "$PROJECT/helpers" "$PROJECT/tests" "$PROJECT/docs" "$TMP_DIR/tools" "$TMP_DIR/system"
cp "$SCRIPT_DIR/../quality.sh" "$PROJECT/"
cp "$SCRIPT_DIR/../helpers/install-chromium.sh" "$PROJECT/helpers/"
echo 'VERSION="1"' > "$PROJECT/run.sh"
echo 'const VERSION = "1";' > "$PROJECT/docs/dashboard.js"
cat > "$PROJECT/tests/test-probe.sh" <<'PROBE'
#!/bin/bash
echo "BROWSER=[${CHROMIUM_PATH:-}]"
PROBE
chmod +x "$PROJECT/tests/test-probe.sh"

# A PATH holding only what quality.sh needs, so the host's chromium is not on it.
for tool in bash dirname basename uname grep head cut sed; do
    ln -s "$(command -v "$tool")" "$TMP_DIR/tools/$tool"
done
printf '#!/bin/sh\n' > "$TMP_DIR/system/chromium"
chmod +x "$TMP_DIR/system/chromium"
WITH_SYSTEM="$TMP_DIR/system:$TMP_DIR/tools"

# expect NAME BROWSER CHROMIUM_PATH CACHE PATH
expect() {
    local output rc=0
    output="$(env CHROMIUM_PATH="$3" XDG_CACHE_HOME="$4" PATH="$5" bash "$PROJECT/quality.sh" 2>&1)" || rc=$?
    if [ "$rc" -eq 0 ] && grep -qFx "BROWSER=[$2]" <<<"$output"; then
        echo "  PASS: $1"
    else
        echo "  FAIL: $1 (status $rc)"
        echo "$output"
        FAIL_COUNT=$((FAIL_COUNT + 1))
    fi
}

EMPTY="$TMP_DIR/empty-cache"
INSTALLED_CACHE="$TMP_DIR/installed-cache"
PINNED="$(XDG_CACHE_HOME="$INSTALLED_CACHE" "$PROJECT/helpers/install-chromium.sh" --path)"
mkdir -p "$(dirname "$PINNED")"
cp "$TMP_DIR/system/chromium" "$PINNED"

expect "without a pinned copy, chromium on PATH is used" "$TMP_DIR/system/chromium" "" "$EMPTY" "$WITH_SYSTEM"
expect "the pinned copy wins over chromium on PATH" "" "" "$INSTALLED_CACHE" "$WITH_SYSTEM"
expect "CHROMIUM_PATH wins over chromium on PATH" "/chosen/browser" "/chosen/browser" "$EMPTY" "$WITH_SYSTEM"
expect "with no browser anywhere, none is invented" "" "" "$EMPTY" "$TMP_DIR/tools"
mkdir "$TMP_DIR/plan9"
printf '#!/bin/sh\necho Plan9\n' > "$TMP_DIR/plan9/uname"
chmod +x "$TMP_DIR/plan9/uname"
expect "a machine with no pinned build uses chromium on PATH" \
    "$TMP_DIR/system/chromium" "" "$EMPTY" "$TMP_DIR/plan9:$WITH_SYSTEM"

[ "$FAIL_COUNT" -eq 0 ]
