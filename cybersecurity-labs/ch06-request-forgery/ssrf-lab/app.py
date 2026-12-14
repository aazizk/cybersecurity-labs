import os, socket, ipaddress
from urllib.parse import urlparse
import requests
from flask import Flask, request

app = Flask(__name__)
FIXED = os.environ.get("FIXED") == "1"

@app.route("/preview")
def preview():
    url = request.args.get("url", "")
    if FIXED:
        host = urlparse(url).hostname or ""
        try:
            ip = ipaddress.ip_address(socket.gethostbyname(host))
        except Exception:
            return "Blocked: could not resolve host\n", 400
        if ip.is_private or ip.is_loopback or ip.is_link_local:
            return "Blocked: internal/private addresses are not allowed\n", 403
    return requests.get(url, timeout=5).text
