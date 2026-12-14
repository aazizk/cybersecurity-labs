import os, secrets
from flask import Flask, request, session, abort, redirect, jsonify

app = Flask(__name__)
app.secret_key = "lab-only-secret"
FIXED = os.environ.get("FIXED") == "1"
STATE = {"email": "victim@example.com"}

@app.route("/")
def index():
    session["user"] = "victim"
    return redirect("/account")

@app.route("/account")
def account():
    return f"Current email on file: {STATE['email']}"

@app.route("/change-email-form")
def change_form():
    token = secrets.token_hex(16)
    session["csrf"] = token
    return (f"<form method='post' action='/change-email'>"
            f"<input name='email'><input type='hidden' name='csrf' value='{token}'>"
            f"<button>Change</button></form>")

@app.route("/change-email", methods=["POST"])
def change_email():
    if "user" not in session:
        abort(401)
    expected = session.get("csrf")
    if FIXED and (not expected or request.form.get("csrf") != expected):
        abort(403)
    STATE["email"] = request.form["email"]
    return "Email changed"

@app.route("/api/change-email", methods=["POST"])
def api_change_email():
    if "user" not in session:
        abort(401)
    STATE["email"] = request.get_json()["email"]
    return jsonify(ok=True)
