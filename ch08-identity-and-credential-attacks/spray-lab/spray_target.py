import os, time
from flask import Flask, request, abort

app = Flask(__name__)
KEYBY = os.environ.get("KEYBY", "user")
MAX_DELAY_SECONDS = 16
USERS = {f"user{i}": f"Str0ng-random-{i}-x9Q!" for i in range(1, 9)}
USERS["user9"] = "Summer2024!"
USERS["user10"] = "Summer2024!"
FAILS = {}

@app.route("/login", methods=["POST"])
def login():
    u = request.form.get("username", "")
    p = request.form.get("password", "")
    key = u if KEYBY == "user" else request.remote_addr
    n = FAILS.get(key, 0)
    if n > 0:
        time.sleep(min(2 ** (n - 1), MAX_DELAY_SECONDS))
    if USERS.get(u) == p:
        FAILS.pop(key, None)
        return "LOGIN OK\n"
    FAILS[key] = n + 1
    abort(401)
