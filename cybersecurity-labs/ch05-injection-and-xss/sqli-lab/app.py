import os, sqlite3
from flask import Flask, request, abort

app = Flask(__name__)
FIXED = os.environ.get("FIXED") == "1"

db = sqlite3.connect(":memory:", check_same_thread=False)
db.execute("CREATE TABLE users (username TEXT, password TEXT, secret TEXT)")
db.execute("INSERT INTO users VALUES ('alice', 'alicepw', 'alice secret')")
db.execute("INSERT INTO users VALUES ('admin', 'S3curePw!', 'admin secret')")

@app.route("/login", methods=["POST"])
def login():
    u = request.form.get("username", "")
    p = request.form.get("password", "")
    if FIXED:
        row = db.execute(
            "SELECT username, secret FROM users WHERE username = ? AND password = ?", (u, p)
        ).fetchone()
    else:
        query = f"SELECT username, secret FROM users WHERE username = '{u}' AND password = '{p}'"
        row = db.execute(query).fetchone()
    if row is None:
        abort(401)
    return f"Logged in as {row[0]}. Secret: {row[1]}\n"
