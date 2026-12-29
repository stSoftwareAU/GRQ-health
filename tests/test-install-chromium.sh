#!/bin/bash
# Test for Issue #229: helpers/install-chromium.sh installs only the pinned
# browser. `curl` is a stub that writes a small zip, so nothing is downloaded.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALLER="$SCRIPT_DIR/../helpers/install-chromium.sh"

echo "Testing Issue #229: the pinned Chromium installer"
echo "================================================="

FAIL_COUNT=0
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

pass() { echo "  PASS: $1"; }
fail() { echo "  FAIL: $1"; FAIL_COUNT=$((FAIL_COUNT + 1)); }

# The host is pinned too, so the test runs the same everywhere.
BIN="$TMP_DIR/bin"
mkdir -p "$BIN"
cat > "$BIN/uname" <<'STUB'
#!/bin/sh
case "$1" in -s) echo "${FAKE_OS:-Linux}" ;; -m) echo "${FAKE_ARCH:-x86_64}" ;; esac
STUB
cat > "$BIN/curl" <<'STUB'
#!/bin/sh
while [ "$1" != "-o" ]; do shift; done
echo "$3" >> "$FAKE_LOG"
[ -f "$FAKE_ZIP" ] || exit 22 # what curl -f returns for an HTTP error
cp "$FAKE_ZIP" "$2"
STUB
chmod +x "$BIN/uname" "$BIN/curl"

export FAKE_ZIP="$TMP_DIR/browser.zip" FAKE_LOG="$TMP_DIR/downloads"
python3 - "$FAKE_ZIP" "$TMP_DIR/broken.zip" <<'PY'
import sys, zipfile
for path, script in zip(sys.argv[1:], ("echo stub-browser", "echo libnss3.so: cannot open; exit 127")):
    entry = zipfile.ZipInfo("chrome-headless-shell-linux64/chrome-headless-shell")
    entry.create_system, entry.external_attr = 3, 0o100755 << 16
    with zipfile.ZipFile(path, "w") as archive:
        archive.writestr(entry, f"#!/bin/sh\n{script}\n")
PY

RC=0
OUTPUT=""
install_as() {
    local cache="$1"
    shift
    RC=0
    OUTPUT="$(PATH="$BIN:$PATH" XDG_CACHE_HOME="$cache" bash "$INSTALLER" "$@" 2>&1)" || RC=$?
}

# refused <name> <text the message must contain>: the last install failed for
# that reason and left nothing in its cache, "$TMP_DIR/bad".
refused() {
    if [ "$RC" -ne 0 ] && [[ "$OUTPUT" == *"$2"* ]] && [ -z "$(ls -A "$TMP_DIR/bad/grq-health")" ]; then
        pass "$1 is refused and leaves nothing behind"
    else
        fail "$1 was not refused as expected (status $RC): $OUTPUT"
    fi
}

FAKE_ZIP="$TMP_DIR/none" install_as "$TMP_DIR/bad"
refused "a failed download" "cannot download https://"

# The stub zip is not the pinned one, so the real hash check must refuse it.
install_as "$TMP_DIR/bad"
refused "a download with the wrong hash" "SHA-256 mismatch"

# From here a stub hash tool vouches for any zip, to reach the steps after.
PINNED="$(printf '%s' "$OUTPUT" | sed -n 's/.*expected \([0-9a-f]\{64\}\),.*/\1/p')"
printf '#!/bin/sh\necho "%s  $1"\n' "$PINNED" > "$BIN/sha256sum"
chmod +x "$BIN/sha256sum"

FAKE_ZIP="$TMP_DIR/broken.zip" install_as "$TMP_DIR/bad"
refused "a browser that does not start" "libnss3.so: cannot open"

install_as "$TMP_DIR/good" --path
BROWSER="$OUTPUT"
if [ "$RC" -eq 0 ] && [ ! -e "$TMP_DIR/good" ]; then
    pass "--path installs nothing"
else
    fail "--path failed or installed something (status $RC): $OUTPUT"
fi
install_as "$TMP_DIR/good"
if [ "$RC" -eq 0 ] && [ "$("$BROWSER")" = "stub-browser" ]; then
    pass "a download with the pinned hash is installed where --path says"
else
    fail "the pinned download was not installed at $BROWSER (status $RC): $OUTPUT"
fi

: > "$FAKE_LOG"
install_as "$TMP_DIR/good"
if [ "$RC" -eq 0 ] && [ ! -s "$FAKE_LOG" ]; then
    pass "an installed browser is not downloaded again"
else
    fail "an installed browser was downloaded again (status $RC): $OUTPUT"
fi

rm "$BROWSER"
install_as "$TMP_DIR/good"
if [ "$RC" -ne 0 ] && [[ "$OUTPUT" == *"holds no browser; remove it"* ]]; then
    pass "a damaged install is reported"
else
    fail "a damaged install was not reported (status $RC): $OUTPUT"
fi

for host in "Linux aarch64 linux-arm64" "Darwin arm64 mac-arm64" "Darwin x86_64 mac-x64"; do
    read -r os arch platform <<< "$host"
    FAKE_OS="$os" FAKE_ARCH="$arch" install_as "$TMP_DIR/other" --path
    if [ "$RC" -eq 0 ] && [[ "$OUTPUT" == *"/chrome-headless-shell-$platform/chrome-headless-shell" ]]; then
        pass "$os $arch uses the $platform build"
    else
        fail "$os $arch did not use the $platform build (status $RC): $OUTPUT"
    fi
done
FAKE_OS="Plan9" install_as "$TMP_DIR/other" --path
if [ "$RC" -ne 0 ] && [[ "$OUTPUT" == *"no pinned Chromium for Plan9"* ]]; then
    pass "a machine with no pinned build is named"
else
    fail "a machine with no pinned build was not refused (status $RC): $OUTPUT"
fi

[ "$FAIL_COUNT" -eq 0 ]
