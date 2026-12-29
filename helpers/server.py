#!/usr/bin/env python3
"""Serve the dashboard in docs/ for local testing (standard-library Python only).

    python3 helpers/server.py [port]        the port defaults to 8000

Entry pages come from simple.html for `?simple=true` and for clients that do not
run service workers, such as monitors and curl, and from index.html otherwise.
"""

import argparse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, unquote

DOCS = Path(__file__).resolve().parent.parent / "docs"

# A literal table, so types never depend on the host's own MIME files.
MIME_TYPES = {
    ".html": "text/html",
    ".css": "text/css",
    ".js": "application/javascript",
    ".json": "application/json",
    ".png": "image/png",
    ".jpg": "image/jpeg",
    ".jpeg": "image/jpeg",
    ".gif": "image/gif",
    ".svg": "image/svg+xml",
    ".ico": "image/x-icon",
    ".csv": "text/csv",
    ".tsv": "text/tab-separated-values",
    ".txt": "text/plain",
    ".xml": "application/xml",
    ".pdf": "application/pdf",
}

SIMPLE_CLIENTS = (
    "bot", "crawler", "spider", "monitor", "uptimerobot", "pingdom", "statuscake",
    "curl", "wget", "python-requests", "java", "go-http-client",
)


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        raw, _, query = self.path.partition("?")
        path = unquote(raw)
        if path in ("/", "/index.html", "/docs", "/docs/"):
            path = "/simple.html" if self.wants_simple(query) else "/index.html"
        elif path.startswith("/docs/"):
            path = path[len("/docs"):]
        target = find(path)
        if target is None:
            self.send_error(404)
            return
        body = target.read_bytes()
        self.send_response(200)
        self.send_header("Content-Type", MIME_TYPES.get(target.suffix.lower(), "application/octet-stream"))
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-cache, no-store, must-revalidate")
        self.send_header("Pragma", "no-cache")
        self.send_header("Expires", "0")
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(body)

    do_HEAD = do_GET

    def wants_simple(self, query):
        agent = self.headers.get("User-Agent", "").lower()
        return parse_qs(query).get("simple") == ["true"] or any(name in agent for name in SIMPLE_CLIENTS)


def find(path):
    """The file at a decoded URL path, or None when it is absent or outside docs/."""
    try:
        # Resolved before the check, so neither `..` nor a symlink leads out.
        target = (DOCS / path.lstrip("/")).resolve(strict=True)
    except (OSError, ValueError, RuntimeError):  # NUL byte; symlink loop before Python 3.13
        return None
    return target if DOCS in target.parents and target.is_file() else None


def main():
    parser = argparse.ArgumentParser(description="Serve the dashboard in docs/.")
    parser.add_argument("port", nargs="?", type=int, default=8000)
    port = parser.parse_args().port
    # Bind first, so a taken port fails before anything claims to be serving.
    with ThreadingHTTPServer(("", port), Handler) as server:
        print(f"Serving {DOCS} at http://localhost:{server.server_port}/", flush=True)
        print("Press Ctrl+C to stop", flush=True)
        try:
            server.serve_forever()
        except KeyboardInterrupt:
            pass


if __name__ == "__main__":
    main()
