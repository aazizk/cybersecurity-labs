import os, secrets
from flask import Flask, request, render_template_string, redirect

app = Flask(__name__)
FIXED = os.environ.get("FIXED") == "1"
ENTRIES = []
VALID = set()

PAGE = ("<h1>Guestbook</h1><form method='post'><input name='name'><button>Sign</button></form>"
        "{% for n in entries %}<p>{{ n|safe }}</p>{% endfor %}")

@app.route("/")
def home():
    if request.cookies.get("session_id") in VALID:
        return "Welcome, alice!\n"
    return "Not logged in\n"

@app.route("/login")
def login():
    sid = secrets.token_hex(8)
    VALID.add(sid)
    resp = redirect("/guestbook")
    resp.set_cookie("session_id", sid, httponly=FIXED)
    return resp

@app.route("/guestbook", methods=["GET", "POST"])
def guestbook():
    if request.method == "POST":
        ENTRIES.append(request.form.get("name", ""))
    return render_template_string(PAGE, entries=ENTRIES)
