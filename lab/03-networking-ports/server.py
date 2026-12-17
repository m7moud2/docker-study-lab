#!/usr/bin/env python3
from http.server import BaseHTTPRequestHandler, HTTPServer
import json
import os
import socket


class LabHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        payload = {
            "status": "ok",
            "message": "Hello from Docker Study Lab!",
            "hostname": socket.gethostname(),
            "lab_version": os.environ.get("LAB_VERSION", "unknown"),
        }
        body = json.dumps(payload, indent=2).encode("utf-8")
        self.send_response(200)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


if __name__ == "__main__":
    server = HTTPServer(("0.0.0.0", 8000), LabHandler)
    print("Study Lab server listening on 0.0.0.0:8000 ...")
    server.serve_forever()
