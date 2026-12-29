#!/bin/bash
# Install the pinned headless Chromium that tests/run-js.py runs the dashboard's
# JavaScript checks in. Nothing is unpacked until its SHA-256 matches.
#
# Usage:
#   helpers/install-chromium.sh          install it into the user's cache
#   helpers/install-chromium.sh --path   print where it belongs, install nothing
set -euo pipefail

die() {
    echo "install-chromium.sh: $*" >&2
    exit 1
}

# Change a version and its SHA-256 together. The publisher lists no hashes, so
# each pair is one this organisation already uses: Linux from VibeCoder's
# container/Containerfile, macOS from GRQ's worker/shared/ato_pdf_renderer.sh.
case "$(uname -s)-$(uname -m)" in
    Linux-x86_64)
        PLATFORM="linux64"
        VERSION="161.0.8219.4"
        SHA256="5a72bbd73f9031eaca95a604d8e0c2a88286bf35109f2036928ca28c0152a430"
        ;;
    Linux-aarch64)
        PLATFORM="linux-arm64"
        VERSION="161.0.8219.4"
        SHA256="92677b97e77ff53aea4b4711b03521179adb880d199b90ba0b838e17273ec5e9"
        ;;
    Darwin-arm64)
        PLATFORM="mac-arm64"
        VERSION="159.0.8154.112"
        SHA256="8f64b835cbc04ab0a6f6cf014fcf5b1acd97bc386045e96d5e3d8fddc9714a54"
        ;;
    Darwin-x86_64)
        PLATFORM="mac-x64"
        VERSION="159.0.8154.112"
        SHA256="07deeee4d25bd2e561f7c5c215dd777e0d691f2088956f73d473323a8d3075a8"
        ;;
    *) die "no pinned Chromium for $(uname -s) $(uname -m)" ;;
esac

NAME="chrome-headless-shell-${PLATFORM}"
URL="https://storage.googleapis.com/chrome-for-testing-public/${VERSION}/${PLATFORM}/${NAME}.zip"
CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/grq-health"
DEST="${CACHE}/chromium-${VERSION}"
BROWSER="${DEST}/${NAME}/chrome-headless-shell"

case "${1:-}" in
    --path)
        echo "$BROWSER"
        exit 0
        ;;
    "") ;;
    *) die "unknown argument: $1" ;;
esac

if [ -x "$BROWSER" ]; then
    echo "Chromium ${VERSION} is already installed: $BROWSER"
    exit 0
fi
[ ! -e "$DEST" ] || die "$DEST exists but holds no browser; remove it and try again"

mkdir -p "$CACHE"
WORK="$(mktemp -d "${CACHE}/install.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT

curl --proto '=https' -fsSL --retry 3 --connect-timeout 30 --max-time 600 \
    -o "$WORK/browser.zip" "$URL" || die "cannot download $URL"

if command -v sha256sum >/dev/null 2>&1; then
    ACTUAL="$(sha256sum "$WORK/browser.zip")"
else
    ACTUAL="$(shasum -a 256 "$WORK/browser.zip")"
fi
ACTUAL="${ACTUAL%% *}"
[ "$ACTUAL" = "$SHA256" ] || die "SHA-256 mismatch for $URL: expected $SHA256, got $ACTUAL"

unzip -q "$WORK/browser.zip" -d "$WORK/unpacked"
# Start it once, so a missing system library is reported here, not by a check.
"$WORK/unpacked/$NAME/chrome-headless-shell" --version || die "the downloaded Chromium does not start"
# One rename, so an interrupted install never leaves half a browser behind.
mv "$WORK/unpacked" "$DEST"
echo "Installed Chromium ${VERSION}: $BROWSER"
