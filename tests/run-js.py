#!/usr/bin/env python3
"""Run one JavaScript check in headless Chromium (standard-library Python only).

    tests/run-js.py SCRIPT [ARG...]     SCRIPT is a file, or - to read stdin

SCRIPT runs as an ES module in a Web Worker (tests/run-js-worker.js), so a check
can define its own `document` and `window`, which a page would refuse. It gets:

    runner.args             the ARGs, as strings
    runner.readText(path)   a file's text, if it is an ARG, below an ARG, or
                            below SCRIPT's own directory
    runner.fileUrl(path)    the same file as a URL that import() accepts
    runner.exit(code)       stop now with this exit status

console.log goes to stdout and console.error to stderr once SCRIPT ends, which
is when its top-level code has finished: await any work that must be reported.
The exit status is 0 or the runner.exit() code. Anything that stops the check
from finishing is a failure with a message: an uncaught error, no browser, a
browser that dies, or no result within GRQ_JS_TIMEOUT seconds (default 60).

The browser is $CHROMIUM_PATH, else the copy helpers/install-chromium.sh installs.
"""

import json
import os
import secrets
import shutil
import signal
import subprocess
import sys
import tempfile
import threading
import time
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import unquote, urlsplit

TESTS_DIR = Path(__file__).resolve().parent
INSTALLER = TESTS_DIR.parent / "helpers" / "install-chromium.sh"

PAGE = b"""<!doctype html><script>
new Worker("worker.js", { type: "module" }).onerror = (event) => fetch("result", {
    method: "POST",
    body: JSON.stringify({ code: 1, output: [["stderr", `worker failed: ${event.message}\\n`]] }),
});
</script>"""


class Run(ThreadingHTTPServer):
    """Serves one check to the browser and receives its result."""

    daemon_threads = True

    def __init__(self, script, args):
        super().__init__(("127.0.0.1", 0), Handler)
        # Other local users can reach the port, so every URL carries a secret.
        self.base = f"/{secrets.token_urlsafe(16)}/"
        self.stdin = sys.stdin.buffer.read() if script == "-" else None
        self.config = {"args": args, "cwd": os.getcwd(), "script": script}
        readable = args if script == "-" else [*args, os.path.dirname(os.path.abspath(script))]
        self.roots = [Path(p).resolve() for p in readable if p and os.path.exists(p)]
        self.result = None
        self.done = threading.Event()

    def read(self, path):
        """The file's bytes. Resolved before the check, so no link leads out."""
        target = Path(path).resolve(strict=True)
        if not any(target == root or root in target.parents for root in self.roots):
            raise PermissionError(f"{path} is not one of the paths given to run-js.py")
        return target.read_bytes()


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        path = unquote(urlsplit(self.path).path)
        if not path.startswith(self.server.base):
            self.send_error(404)
            return
        name = path[len(self.server.base):]
        try:
            if name == "":
                self.reply("text/html", PAGE)
            elif name == "config.json":
                self.reply("application/json", json.dumps(self.server.config).encode())
            elif name == "worker.js":
                self.reply("text/javascript", (TESTS_DIR / "run-js-worker.js").read_bytes())
            elif name == "stdin.js" and self.server.stdin is not None:
                self.reply("text/javascript", self.server.stdin)
            elif name.startswith("file/"):
                kind = "text/javascript" if name.endswith(".js") else "text/plain"
                self.reply(kind, self.server.read(name[len("file"):]))
            else:
                self.send_error(404)
        except OSError as error:
            self.reply("text/plain", str(error).encode(), status=404)

    def do_POST(self):
        if self.path != self.server.base + "result":
            self.send_error(404)
            return
        body = self.rfile.read(int(self.headers["Content-Length"]))
        self.reply("text/plain", b"")
        if not self.server.done.is_set():
            self.server.result = json.loads(body)
            self.server.done.set()

    def reply(self, kind, body, status=200):
        self.send_response(status)
        self.send_header("Content-Type", f"{kind}; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        # A check may load only what this server gives it, never the network.
        self.send_header("Content-Security-Policy", "default-src 'self' 'unsafe-inline' 'unsafe-eval'")
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *args):
        pass


def fail(message):
    sys.exit(f"run-js.py: {message}")


def find_browser():
    path = os.environ.get("CHROMIUM_PATH")
    if not path:
        asked = subprocess.run([str(INSTALLER), "--path"], stdout=subprocess.PIPE)
        if asked.returncode:
            fail("no Chromium for this machine; set CHROMIUM_PATH")
        path = asked.stdout.decode().strip()
    if not (os.path.isfile(path) and os.access(path, os.X_OK)):
        fail(f"no Chromium at {path}. Run helpers/install-chromium.sh, or set CHROMIUM_PATH")
    return path


def run_in_browser(browser, run, timeout):
    """Wait for the check's result; the browser never outlives this call."""
    profile = tempfile.mkdtemp(prefix="run-js-")
    command = [
        browser,
        "--headless",
        "--no-first-run",
        "--disable-background-networking",
        "--disable-dev-shm-usage",
        f"--user-data-dir={profile}",
    ]
    if sys.platform.startswith("linux"):
        # Containers and CI runners refuse the sandbox its namespaces, and the
        # browser loads nothing but this repository's own code.
        command.append("--no-sandbox")
    command.append(f"http://127.0.0.1:{run.server_port}{run.base}")
    log_path = os.path.join(profile, "browser.log")
    process = None
    try:
        with open(log_path, "wb") as log:
            process = subprocess.Popen(command, stdin=subprocess.DEVNULL, stdout=log, stderr=log)
        deadline = time.monotonic() + timeout
        while not run.done.wait(0.1):
            if process.poll() is not None:
                said = Path(log_path).read_text(errors="replace").strip()
                fail(f"{browser} exited with status {process.returncode} before the check ended:\n{said}")
            if time.monotonic() > deadline:
                fail(f"no result within {timeout:g}s; does the check await something that never settles?")
    finally:
        if process is not None:
            process.kill()
            process.wait()
        # The browser's helpers exit just after it and may still be writing here.
        for _ in range(50):
            shutil.rmtree(profile, ignore_errors=True)
            if not os.path.exists(profile):
                break
            time.sleep(0.1)


def main():
    if len(sys.argv) < 2:
        fail("usage: run-js.py SCRIPT|- [ARG...]")
    script, args = sys.argv[1], sys.argv[2:]
    if script != "-" and not os.path.isfile(script):
        fail(f"no such script: {script}")
    timeout = float(os.environ.get("GRQ_JS_TIMEOUT", "60"))
    # Exit through `finally`, so a stopped test run leaves no browser behind.
    signal.signal(signal.SIGTERM, lambda *_: sys.exit(143))

    browser = find_browser()
    with Run(script, args) as run:
        threading.Thread(target=run.serve_forever, daemon=True).start()
        run_in_browser(browser, run, timeout)
        run.shutdown()

    for stream, text in run.result["output"]:
        target = sys.stderr if stream == "stderr" else sys.stdout
        target.buffer.write(text.encode("utf-8", "replace"))
        target.flush()
    sys.exit(run.result["code"])


if __name__ == "__main__":
    main()
