import os
from flask import Flask, request, render_template_string

app = Flask(__name__)
FIXED = os.environ.get("FIXED") == "1"
FILTER = "" if FIXED else "|safe"
ENTRIES = []

SEARCH = "<h1>Search</h1><p>You searched for: {{ q%s }}</p>" % FILTER
GUEST = ("<h1>Guestbook</h1><form method='post'><input name='name'><button>Sign</button></form>"
         "{%% for n in entries %%}<p>{{ n%s }}</p>{%% endfor %%}") % FILTER

@app.route("/search")
def search():
    return render_template_string(SEARCH, q=request.args.get("q", ""))

@app.route("/guestbook", methods=["GET", "POST"])
def guestbook():
    if request.method == "POST":
        ENTRIES.append(request.form.get("name", ""))
    return render_template_string(GUEST, entries=ENTRIES)
