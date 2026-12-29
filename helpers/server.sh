#!/bin/bash
set -euo pipefail

# Serve the dashboard locally with Python 3 (standard library only).
#
# Usage:
#   ./helpers/server.sh [port]
#
# Default port is 8000 if not specified.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v python3 >/dev/null 2>&1; then
    echo "❌ Error: Python 3 is not installed or not in PATH" >&2
    exit 1
fi

exec python3 "$SCRIPT_DIR/server.py" "$@"
