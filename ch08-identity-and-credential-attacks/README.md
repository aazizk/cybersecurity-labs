# Chapter 8: Identity and Credential Attacks

Book sections: **a dictionary attack and exponential backoff** and **password spraying**

Both labs use Flask in the shared virtual environment (run `./setup.sh` once from the repository root) and need **two terminals**: Terminal 1 runs the server and stays busy, Terminal 2 runs the attack.

## `dictionary-attack-lab/`

Files: `login_target.py` (the server), `words.txt` (ten passwords, one per line), `run.sh`, `attack.sh`.

```bash
# Terminal 1
cd ch08-identity-and-credential-attacks/dictionary-attack-lab
./run.sh                 # undefended

# Terminal 2
cd ch08-identity-and-credential-attacks/dictionary-attack-lab
./attack.sh              # the sixth word, Summer2024!, returns 200 in under a second
```

In Terminal 1 press Ctrl+C and start the defended version with `./run.sh fixed`. Run `./attack.sh` again: it now takes about 31 seconds, while a user who mistypes once or twice would barely notice.

## `spray-lab/`

Ten accounts: eight with strong random passwords, two (`user9`, `user10`) sharing `Summer2024!`. `spray_target.py` reads the environment variable `KEYBY` to decide what the backoff counter is keyed by.

```bash
# Terminal 1
cd ch08-identity-and-credential-attacks/spray-lab
./run.sh                 # keyed by username (default)

# Terminal 2
cd ch08-identity-and-credential-attacks/spray-lab
./spray.sh               # user9 and user10 fall on the first try; ~25 s of delay lands on the safe accounts
```

In Terminal 1 press Ctrl+C and run `./run.sh ip`, then `./spray.sh` again. It slows to a crawl because every request comes from one address. Press Ctrl+C in Terminal 2 once you see it slowing down.

**What to take from it:** a defence is only as good as the axis it watches. Per-IP throttling has its own costs (shared office addresses, botnets), so real defences layer several signals.
