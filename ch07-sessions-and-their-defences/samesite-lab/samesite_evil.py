from flask import Flask
app = Flask(__name__)

@app.route("/")
def post_attack():
    return """<form id="f" method="post" action="http://127.0.0.1:5010/csrf-test"></form>
<script>document.getElementById("f").submit();</script>"""

@app.route("/link")
def link_attack():
    return '<a href="http://127.0.0.1:5010/csrf-test">Click for a prize</a>'
