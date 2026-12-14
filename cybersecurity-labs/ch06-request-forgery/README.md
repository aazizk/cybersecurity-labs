# Chapter 6: Request Forgery (CSRF and SSRF)

Book sections: **Try it yourself: forging an email change** and **Try it yourself: reaching an unpublished internal service**

## `csrf-lab/`: a pretend bank and a pretend attacker site

Files: `bank.py` (the victim, with a `FIXED=1` mode that requires a CSRF token) and `evil.py` (the attacker, with two pages).

Set up Flask once from the repository root with `./setup.sh`. Before you start, delete cookies and site data for `127.0.0.1` and `localhost` in your browser, because browsers share cookies between ports.

You need **two terminals** plus your browser:

```bash
# Terminal 1
cd ch06-request-forgery/csrf-lab
./run-bank.sh

# Terminal 2
cd ch06-request-forgery/csrf-lab
./run-evil.sh
```

Then, in the browser:

1. **Attack 1, plain form.** Open `http://127.0.0.1:5001/` (logs you in as the victim). Then open `http://127.0.0.1:5002/form`. Now open `http://127.0.0.1:5001/account`: it shows `attacker@evil.example`.
2. **Attack 2, JSON `fetch()`.** In Terminal 1 press Ctrl+C and run `./run-bank.sh` again (this resets the email). Log in at `http://127.0.0.1:5001/`. Open the developer tools (F12), Network tab, tick **Preserve log**, then open `http://127.0.0.1:5002/json`. You see an `OPTIONS` request return `200`, but the real `POST` is blocked by CORS. `/account` is unchanged.
3. **The fix.** In Terminal 1 press Ctrl+C and run `./run-bank.sh fixed`. Log in at `http://127.0.0.1:5001/`, then open `http://127.0.0.1:5002/form`. You get `403 Forbidden` and `/account` still shows `victim@example.com`.
4. **The real form still works.** Open `http://127.0.0.1:5001/change-email-form`, type a new address and click **Change**. It prints `Email changed`.

A `401` in step 4 means you skipped the login visit, or an old `session` cookie from another lab is in your browser. Delete the cookies for `127.0.0.1` and start again from the login.

## `ssrf-lab/`: reaching a service that is not published

`internal.py` stands in for an internal admin panel or the cloud metadata service and returns fake credentials. `app.py` fetches any URL it is given; with `FIXED=1` it resolves the host first and refuses private addresses.

```bash
cd ch06-request-forgery/ssrf-lab
./lab.sh start     # network, internal service (no published port), vulnerable app
./lab.sh attack    # direct access fails; access through the vulnerable app works
./lab.sh fix       # replaces the app with the FIXED=1 version
./lab.sh verify    # the internal address is now blocked; a public address still works
./lab.sh cleanup   # removes both containers, then the network
```

**Only test a real cloud instance's metadata service on an instance you own.** Exploit-style testing belongs in a local sandbox like this one.
