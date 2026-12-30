#!/bin/bash
# Test for Issue #229: tests/run-js.py runs the JavaScript checks in Chromium.
#
# Every JavaScript check trusts the runner to turn a fault into a failure, so
# this asserts on what a caller sees: the output, the exit status, and a message
# that names the cause.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RUN_JS="$SCRIPT_DIR/run-js.py"

echo "Testing Issue #229: JavaScript checks run in headless Chromium"
echo "=============================================================="

FAIL_COUNT=0
TMP_DIR="$(cd "$(mktemp -d)" && pwd -P)"
trap 'rm -rf "$TMP_DIR"' EXIT

pass() { echo "  PASS: $1"; }
fail() { echo "  FAIL: $1"; FAIL_COUNT=$((FAIL_COUNT + 1)); }

# expect <name> <status> <stdout> <text in stderr> <javascript> [arg...]
expect() {
    local name="$1" status="$2" out="$3" err="$4" code="$5" rc=0
    shift 5
    printf '%s' "$code" | "$RUN_JS" - "$@" >"$TMP_DIR/out" 2>"$TMP_DIR/err" || rc=$?
    if [ "$rc" -eq "$status" ] && [ "$(cat "$TMP_DIR/out")" = "$out" ] && [[ "$(cat "$TMP_DIR/err")" == *"$err"* ]]; then
        pass "$name"
    else
        fail "$name (status $rc)"
        sed 's/^/    /' "$TMP_DIR/out" "$TMP_DIR/err"
    fi
}

expect "output, arguments and Unicode arrive" 0 'got a b 💀 {"n":1}' "" \
    'console.log("got", runner.args.join(" "), "💀", { n: 1 });' a b
expect "a check can supply its own document and window" 0 "undefined undefined mine" "" \
    'const before = [typeof document, typeof window];
     globalThis.document = "mine"; console.log(...before, document);'
expect "output before a failure is kept" 1 "before" "boom" \
    'console.log("before"); throw new Error("boom");'
expect "a syntax error fails and is named" 1 "" "SyntaxError" 'const x = ;'
expect "a rejection nothing awaited fails" 1 "" "stray" 'Promise.reject(new Error("stray"));'
expect "an error in a timer fails" 1 "" "late" \
    'setTimeout(() => { throw new Error("late"); }); await new Promise(() => {});'
expect "runner.exit stops with that status" 3 "one" "" \
    'console.log("one"); runner.exit(3); console.log("two");'

mkdir -p "$TMP_DIR/docs"
echo 'export const name = "module";' > "$TMP_DIR/docs/lib.js"
echo "SECRET" > "$TMP_DIR/secret.txt"
ln -s "$TMP_DIR/secret.txt" "$TMP_DIR/docs/link.txt"
ln -s "$TMP_DIR" "$TMP_DIR/docs/up"

expect "an argument's files can be read and imported" 0 'module export const name = "module";' "" \
    'const path = `${runner.args[0]}/lib.js`;
     console.log((await import(runner.fileUrl(path))).name, (await runner.readText(path)).trim());' "$TMP_DIR/docs"
expect "a file given by name can be read" 0 "SECRET" "" \
    'console.log((await runner.readText(runner.args[0])).trim());' "$TMP_DIR/secret.txt"
# The same readable file, now outside every argument: `=` keeps each path from
# being an argument itself.
OUTSIDE=()
REFUSED=""
for path in secret.txt docs/../secret.txt docs/missing/../../secret.txt docs/link.txt \
            docs/up/secret.txt docs/missing/../up/secret.txt; do
    OUTSIDE+=("=$TMP_DIR/$path")
    REFUSED="$REFUSED$path refused
"
done
expect "files outside the arguments are refused" 0 "${REFUSED%?}" "" \
    'const [root, ...paths] = runner.args;
     for (const path of paths.map((arg) => arg.slice(1))) {
         const result = await runner.readText(path).catch((error) =>
             error.message.includes("is not one of the paths given") ? "refused" : error.message);
         console.log(path.slice(root.length - "docs".length), result);
     }' "$TMP_DIR/docs" "${OUTSIDE[@]}"
expect "a missing file is named" 1 "" "gone.txt" \
    'await runner.readText(`${runner.args[0]}/gone.txt`);' "$TMP_DIR/docs"

echo 'import { name } from "./lib.js"; console.log(name, runner.args[0]);' > "$TMP_DIR/docs/main.js"
if [ "$("$RUN_JS" "$TMP_DIR/docs/main.js" arg)" = "module arg" ]; then
    pass "a script file runs and imports its neighbour"
else
    fail "a script file did not run or import its neighbour"
fi

# A server that would answer: only the runner's policy can stop the request.
python3 - "$RUN_JS" <<'PY' && pass "a check cannot reach the network" || fail "a check reached the network"
import subprocess, sys, threading
from http.server import BaseHTTPRequestHandler, HTTPServer

hits = []


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        hits.append(self.path)
        self.send_response(200)
        self.end_headers()

    def log_message(self, *args):
        pass


server = HTTPServer(("127.0.0.1", 0), Handler)
threading.Thread(target=server.serve_forever, daemon=True).start()
code = f'await fetch("http://127.0.0.1:{server.server_port}/", {{ mode: "no-cors" }}).then(() => console.log("open"), () => console.log("refused"));'
out = subprocess.run([sys.argv[1], "-"], input=code, stdout=subprocess.PIPE, text=True).stdout
sys.exit(0 if out == "refused\n" and not hits else f"output {out!r}, requests {hits}")
PY

GRQ_JS_TIMEOUT=2 expect "a check that never settles fails" 1 "" "no result within 2s" \
    'await new Promise(() => {});'
CHROMIUM_PATH="$TMP_DIR/none" expect "a missing browser names the fix" 1 "" "Run helpers/install-chromium.sh" ''
printf '#!/bin/sh\necho "libnss3.so: cannot open" >&2\nexit 127\n' > "$TMP_DIR/broken"
chmod +x "$TMP_DIR/broken"
CHROMIUM_PATH="$TMP_DIR/broken" expect "a browser that will not start says why" 1 "" "libnss3.so: cannot open" ''

# With no CHROMIUM_PATH the runner uses the copy the installer would install.
INSTALLER="$SCRIPT_DIR/../helpers/install-chromium.sh"
BROWSER="${CHROMIUM_PATH:-$("$INSTALLER" --path)}"
export XDG_CACHE_HOME="$TMP_DIR/cache"
CHROMIUM_PATH="" expect "an uninstalled browser names the fix" 1 "" "Run helpers/install-chromium.sh" ''
INSTALLED="$("$INSTALLER" --path)"
mkdir -p "$(dirname "$INSTALLED")"
ln -s "$BROWSER" "$INSTALLED"
CHROMIUM_PATH="" expect "the installed browser is found" 0 "ran" "" 'console.log("ran");'

# The log scanner uses a temporary HOME; the JavaScript half must use ours.
INSTALLED="$(env -u XDG_CACHE_HOME HOME="$TMP_DIR/home" "$INSTALLER" --path)"
mkdir -p "$(dirname "$INSTALLED")"
ln -s "$BROWSER" "$INSTALLED"
rc=0
env -u CHROMIUM_PATH -u XDG_CACHE_HOME HOME="$TMP_DIR/home" \
    "$SCRIPT_DIR/test-memory-monitor-exclusion.sh" >"$TMP_DIR/memory-out" 2>&1 || rc=$?
if [ "$rc" -eq 0 ] && grep -qFx 'Results: 15 passed, 0 failed' "$TMP_DIR/memory-out"; then
    pass "both memory-monitor halves run with the browser in HOME's cache"
else
    fail "memory-monitor checks with the browser in HOME's cache (status $rc)"
    cat "$TMP_DIR/memory-out"
fi

mkdir "$TMP_DIR/bin"
printf '#!/bin/sh\necho Plan9\n' > "$TMP_DIR/bin/uname"
chmod +x "$TMP_DIR/bin/uname"
CHROMIUM_PATH="" PATH="$TMP_DIR/bin:$PATH" expect "a machine with no pinned browser is told" 1 "" "set CHROMIUM_PATH" ''

rc=0
"$RUN_JS" "$TMP_DIR/none.js" 2>"$TMP_DIR/err" || rc=$?
if [ "$rc" -eq 1 ] && grep -qF "no such script: $TMP_DIR/none.js" "$TMP_DIR/err"; then
    pass "a missing script is named"
else
    fail "a missing script was not named (status $rc)"
fi

# This browser stops the runner the way `timeout` would, then lingers.
printf '#!/bin/sh\necho $$ > "%s"\nkill -TERM $PPID\nexec sleep 30\n' "$TMP_DIR/pid" > "$TMP_DIR/lingering"
chmod +x "$TMP_DIR/lingering"
CHROMIUM_PATH="$TMP_DIR/lingering" expect "a stopped runner reports it" 143 "" "" ''
if kill -0 "$(cat "$TMP_DIR/pid")" 2>/dev/null; then
    fail "a stopped runner left its browser running"
else
    pass "a stopped runner leaves no browser behind"
fi

[ "$FAIL_COUNT" -eq 0 ]
