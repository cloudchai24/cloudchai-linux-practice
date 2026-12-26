#!/usr/bin/env python3
"""Lesson 92: the small test program behind the proxy (the "kitchen").

It listens on 127.0.0.1:9000 only, and answers with the two headers it got.
Start: python3 app.py      Stop: Ctrl+C
"""
from http.server import BaseHTTPRequestHandler, HTTPServer


class App(BaseHTTPRequestHandler):
    def do_GET(self):
        host = self.headers.get("Host")
        visitor = self.headers.get("X-Forwarded-For")
        body = f"backend saw Host={host} X-Forwarded-For={visitor}\n".encode()
        self.send_response(200)
        self.send_header("Content-Type", "text/plain")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


HTTPServer(("127.0.0.1", 9000), App).serve_forever()
