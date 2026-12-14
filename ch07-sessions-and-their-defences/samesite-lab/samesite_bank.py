from flask import Flask, request, make_response, jsonify

app = Flask(__name__)

@app.route("/")
def home():
    resp = make_response("logged in\n")
    resp.set_cookie("session", "default")                       # no SameSite set
    resp.set_cookie("session_lax", "lax", samesite="Lax")
    resp.set_cookie("session_strict", "strict", samesite="Strict")
    return resp

@app.route("/csrf-test", methods=["GET", "POST"])
def csrf_test():
    return jsonify(method=request.method,
                   session=request.cookies.get("session"),
                   session_lax=request.cookies.get("session_lax"),
                   session_strict=request.cookies.get("session_strict"))
