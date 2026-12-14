# Chapter 5: Injection and Cross-Site Scripting

Book sections: **Try it yourself: break and fix a login with SQL injection** and **Try it yourself: reflected and stored XSS**

Run both labs only on your own machine.

## `sqli-lab/`: SQL injection (Docker)

`app.py` is a tiny login app. The vulnerable version builds its query with an f-string. With `FIXED=1` it uses parameterized queries.

```bash
cd ch05-injection-and-xss/sqli-lab
./lab.sh start     # vulnerable app on port 8084; checks a good and a bad login
./lab.sh attack    # 4a fails (401), 4b logs in as alice, 4c logs in as admin
./lab.sh fix       # replaces the container with the FIXED=1 version
./lab.sh verify    # the attack now returns 401; the legitimate login still works
./lab.sh cleanup
```

**What to take from it:** the comment marker `--` is what removes the password check. The fix is structural: the database compiles the query before it sees your input.

## `xss-lab/`: reflected and stored XSS (Flask + browser)

Set up Flask once from the repository root with `./setup.sh`. Before you start, delete cookies and site data for `127.0.0.1` and `localhost` in your browser.

```bash
cd ch05-injection-and-xss/xss-lab
./run.sh            # vulnerable; leave it running
```

In your browser:

1. **Reflected XSS:** open `http://localhost:5050/search?q=<script>alert('XSS')</script>`. An alert appears.
2. **Stored XSS:** open `http://localhost:5050/guestbook`, type `<script>alert('XSS')</script>` in the name box and click **Sign**. The alert appears, and again in a private window, because the payload is stored on the server.

Stop the app with Ctrl+C, then start the fixed version and repeat both attacks:

```bash
./run.sh fixed
```

This time the script tag shows as plain text and no alert runs.
