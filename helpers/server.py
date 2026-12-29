#!/usr/bin/env python3
"""Serve the dashboard in docs/ for local testing (standard-library Python only).

    python3 helpers/server.py [port]        the port defaults to 8000

Entry pages come from simple.html for `?simple=true` and for clients that do not
run service workers, such as monitors and curl, and from index.html otherwise.
"""

import argparse
import os
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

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


class Handler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(DOCS), **kwargs)

    def send_head(self):
        url = urlsplit(self.path)
        path = url.path
        if path in ("/", "/index.html", "/docs", "/docs/"):
            path = "/simple.html" if self.wants_simple(url.query) else "/index.html"
        elif path.startswith("/docs/"):
            path = path[len("/docs"):]
        # Checked after resolving, so neither `..` nor a symlink leads out.
        target = Path(self.translate_path(path)).resolve()
        if DOCS not in target.parents or not target.is_file():
            self.send_error(404)
            return None
        self.path = path
        return super().send_head()

    def wants_simple(self, query):
        agent = self.headers.get("User-Agent", "").lower()
        return parse_qs(query).get("simple") == ["true"] or any(name in agent for name in SIMPLE_CLIENTS)

    def guess_type(self, path):
        return MIME_TYPES.get(os.path.splitext(path)[1].lower(), "application/octet-stream")

    def end_headers(self):
        self.send_header("Cache-Control", "no-cache, no-store, must-revalidate")
        self.send_header("Pragma", "no-cache")
        self.send_header("Expires", "0")
        super().end_headers()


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
