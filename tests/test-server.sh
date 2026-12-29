#!/bin/bash
# Test for Issue #229: helpers/server.sh serves the dashboard with Python.
#
# Runs the real helpers against a throwaway docs/ directory whose files say
# which page they are, and asserts on the responses a client receives.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Testing Issue #229: the local dashboard server"
echo "=============================================="

python3 - "$SCRIPT_DIR/../helpers" <<'PY'
import http.client
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

failures = 0


def check(name, actual, expected):
    global failures
    if actual == expected:
        print(f"  PASS: {name}")
    else:
        failures += 1
        print(f"  FAIL: {name}: expected {expected!r}, got {actual!r}")


with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    helpers, docs = root / "helpers", root / "docs"
    helpers.mkdir()
    for name in ("server.sh", "server.py"):
        shutil.copy(Path(sys.argv[1]) / name, helpers / name)
    (docs / "host-status").mkdir(parents=True)
    for name, text in {
        "index.html": "FULL", "simple.html": "SIMPLE", "styles.css": "CSS", "dashboard.js": "JS",
        "a b.txt": "SPACE", "node.log": "LOG", "host-status/index.json": "{}",
    }.items():
        (docs / name).write_text(text)
    (root / "secret.txt").write_text("SECRET")
    (docs / "leak.txt").symlink_to(root / "secret.txt")
    (docs / "out").symlink_to(root)

    # Port 0 asks the system for a free one; the server prints what it got.
    server = subprocess.Popen(["bash", str(helpers / "server.sh"), "0"],
                              stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, text=True)
    try:
        line = server.stdout.readline()
        found = re.search(r"http://localhost:(\d+)/", line)
        if not found:
            sys.exit(f"  FAIL: the server did not say where it is serving: {line!r}")

        def get(path, agent="Mozilla/5.0", method="GET"):
            connection = http.client.HTTPConnection("127.0.0.1", int(found[1]), timeout=10)
            connection.request(method, path, headers={"User-Agent": agent})
            response = connection.getresponse()
            body = response.read().decode()
            connection.close()
            return response, body

        for path in ("/", "/index.html", "/docs", "/docs/"):
            check(f"{path} is the dashboard for a browser", get(path)[1], "FULL")
            check(f"{path} is the simple page for curl", get(path, "curl/8.5")[1], "SIMPLE")
            check(f"{path}?simple=true is the simple page", get(path + "?simple=true")[1], "SIMPLE")
        check("?simple=false is the dashboard", get("/?simple=false")[1], "FULL")

        for path, body, kind in (
            ("/styles.css?t=1", "CSS", "text/css"),
            ("/docs/dashboard.js", "JS", "application/javascript"),
            ("/host-status/index.json", "{}", "application/json"),
            ("/a%20b.txt", "SPACE", "text/plain"),
            ("/node.log", "LOG", "application/octet-stream"),
        ):
            response, text = get(path)
            check(f"{path} is served as {kind}",
                  (response.status, text, response.headers["Content-Type"]), (200, body, kind))

        response, body = get("/styles.css", method="HEAD")
        check("HEAD sends the length and no body", (response.status, body, response.headers["Content-Length"]), (200, "", "3"))
        check("nothing is cached", get("/")[0].headers["Cache-Control"], "no-cache, no-store, must-revalidate")

        # secret.txt exists and is readable, so only the confinement refuses it.
        for path in ("/missing.txt", "/host-status", "/host-status/", "/../secret.txt",
                     "/%2e%2e/secret.txt", "/docs/../../secret.txt", "/missing/../../secret.txt",
                     "/leak.txt", "/out/secret.txt", "/missing/../out/secret.txt",
                     "//secret.txt", f"/{root}/secret.txt", "/index.html%00"):
            response, body = get(path)
            check(f"{path} is not found", (response.status, "SECRET" in body), (404, False))
    finally:
        server.terminate()
        server.wait()

    refused = subprocess.run(["bash", str(helpers / "server.sh"), "eighty"], capture_output=True, text=True)
    check("a port that is not a number is refused by name", (refused.returncode, "'eighty'" in refused.stderr), (2, True))

sys.exit(1 if failures else 0)
PY
