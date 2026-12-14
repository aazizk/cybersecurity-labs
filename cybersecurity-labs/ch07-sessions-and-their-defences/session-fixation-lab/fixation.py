import os, secrets
from flask import Flask, request, make_response, redirect, jsonify

app = Flask(__name__)
FIXED = os.environ.get("FIXED") == "1"
SESSIONS = {}

def current_sid():
    if FIXED:
        return request.cookies.get("sid")
    return request.args.get("sessionid") or request.cookies.get("sid")

@app.route("/")
def home():
    sid = current_sid() or secrets.token_hex(8)
    session = SESSIONS.setdefault(sid, {"logged_in": False, "user": None})
    text = f"Welcome, {session['user']}!\n" if session["logged_in"] else "Please log in at /login?user=alice\n"
    resp = make_response(text)
    resp.set_cookie("sid", sid)
    return resp

@app.route("/login")
def login():
    sid = current_sid() or secrets.token_hex(8)
    if FIXED:
        SESSIONS.pop(sid, None)       # discard the old ID
        sid = secrets.token_hex(8)    # issue a brand-new one at login
    SESSIONS[sid] = {"logged_in": True, "user": request.args.get("user", "alice")}
    resp = redirect("/")
    resp.set_cookie("sid", sid)
    return resp

@app.route("/debug/sessions")
def debug():
    return jsonify(SESSIONS)
