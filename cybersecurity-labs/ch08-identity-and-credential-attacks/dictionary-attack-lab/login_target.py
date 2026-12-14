import os, time
from flask import Flask, request, abort

app = Flask(__name__)
FIXED = os.environ.get("FIXED") == "1"
USERS = {"admin": "Summer2024!"}
FAILS = {}
MAX_DELAY_SECONDS = 16

@app.route("/login", methods=["POST"])
def login():
    u = request.form.get("username", "")
    p = request.form.get("password", "")
    if FIXED:
        n = FAILS.get(u, 0)
        if n > 0:
            time.sleep(min(2 ** (n - 1), MAX_DELAY_SECONDS))
    if USERS.get(u) == p:
        FAILS.pop(u, None)
        return "LOGIN OK\n"
    FAILS[u] = FAILS.get(u, 0) + 1
    abort(401)
