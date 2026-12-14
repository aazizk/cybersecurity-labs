# Cybersecurity from the Ground Up: Lab Code

Companion code for the book *Cybersecurity from the Ground Up: A Hands-On Path from Beginner to Practitioner* by Abdul Aziz Khan.

Every "Try it yourself" lab in the book has a folder here, organised by chapter. The book explains *why* each step works; this repository saves you from retyping the code. Read the chapter first, then run the lab.

**Repository:** https://github.com/aazizk/cybersecurity-labs

## Read this first: safety

- Run these labs **only on your own machine**, in containers or virtual environments you control, or in a cloud account you own.
- The labs contain deliberately vulnerable code (SQL injection, XSS, CSRF, SSRF, weak logins, a world-writable root script). **Never deploy any of it on a real server or expose it to the internet.** Everything binds to `localhost` or a private Docker network.
- Never point the attack scripts at a system you do not own or have written permission to test.
- The AWS labs change a real account. Use a personal sandbox account. The scripts that create or change something ask for confirmation first.

## Quick start

```bash
sudo apt update && sudo apt install -y nmap gobuster nikto tcpdump whois dnsutils jq python3-venv   # Ubuntu, Debian, WSL 2 (Docker and AWS CLI: see docs/PREREQUISITES.md)
git clone https://github.com/aazizk/cybersecurity-labs.git
cd cybersecurity-labs
./check-prereqs.sh      # shows which tools you have and which chapters need the missing ones
./setup.sh              # only needed for chapters 5 to 8 (creates ./venv with Flask)
```

No Git? On the repository page choose **Code, then Download ZIP**, unzip it, and open a terminal in the unzipped folder. If scripts will not run, see "Permission denied" in `docs/TROUBLESHOOTING.md`.

Then open the folder for the chapter you are reading and follow its `README.md`.

**Shell:** every command is written for **bash on Linux** (or WSL 2 on Windows). PowerShell and Command Prompt are not supported, and macOS has not been tested.

## Which chapter has which lab

| Chapter | Folder | Labs | Needs |
|---|---|---|---|
| 1 Networking and the Web Protocol | `ch01-networking-and-web/` | `http-status-codes`, `tls-capture` | Docker, curl; tcpdump, openssl, sudo |
| 2 Linux Security Basics | `ch02-linux-security-basics/` | `cron-privesc-lab` | Docker |
| 3 Reconnaissance and Enumeration | `ch03-reconnaissance-and-enumeration/` | `recon-lab`, `enum-lab` | Docker, nmap, gobuster, whois, dig |
| 4 Vulnerability Assessment | `ch04-vulnerability-assessment/` | `nikto-lab`, `idor-lab` | Docker, nikto, curl |
| 5 Injection and Cross-Site Scripting | `ch05-injection-and-xss/` | `sqli-lab`, `xss-lab` | Docker; Flask venv and a browser |
| 6 Request Forgery: CSRF and SSRF | `ch06-request-forgery/` | `csrf-lab`, `ssrf-lab` | Flask venv and a browser; Docker |
| 7 Sessions and Their Defences | `ch07-sessions-and-their-defences/` | `session-fixation-lab`, `cookie-theft-lab`, `samesite-lab` | Flask venv, a browser |
| 8 Identity and Credential Attacks | `ch08-identity-and-credential-attacks/` | `dictionary-attack-lab`, `spray-lab` | Flask venv, curl |
| 9 Privilege Escalation | (no new code) | Uses the Chapter 2 lab, `cron-privesc-lab` | Docker |
| 10 Federated Identity | (no lab) | Concepts only | |
| 11 Cloud Fundamentals and Misconfigurations | `ch11-cloud-fundamentals-and-misconfigurations/` | `bucket-private-lab`, `sg-audit-lab` | AWS CLI, an account you own; jq |
| 12 Cloud Identity and Access Management | `ch12-cloud-iam/` | `iam-simulator-lab` | AWS CLI (creates nothing) |
| 13 Detection | `ch13-detection/` | `siem-rules-lab` | Python 3; AWS CLI and jq only for your own data |
| 14 The Incident Response Lifecycle and Evidence Handling | `ch14-ir-lifecycle-and-evidence/` | `evidence-lab` | Linux or WSL 2 only |
| 15 Classifying Incidents; 16 Findings and Reports | (no lab) | Writing exercises, no code | |

## How the labs are organised

Each lab folder follows one of three patterns. The chapter `README.md` says which one it uses.

1. **Docker labs** have a single `lab.sh` with one command per step: `./lab.sh start`, then `attack`, `fix`, `verify` and `cleanup`. Run `./lab.sh` with no argument to see the commands. Each step matches a numbered step in the book.
2. **Flask labs** (chapters 5 to 8) have `run*.sh` scripts that start a server in the foreground, so you need the second or third terminal the book describes. The attack is done in your browser or with an `attack.sh` script.
3. **Cloud and local-file labs** (chapters 11 to 14) have one script per stage. The AWS ones ask before they create or change anything.

**Vulnerable and fixed versions.** Each lab has one program with two modes. The vulnerable mode is the default. The fixed mode is switched on by setting `FIXED=1` (or by running the script with the word `fixed`). You always attack first, then fix, then run the *same* attack again to prove the fix. Chapter 8's spray lab uses `KEYBY=user` or `KEYBY=ip` instead.

**Cleaning up.** Every lab ends with `./lab.sh cleanup` or tells you what to delete. Do not skip it: leftover containers hold ports, and leftover cookies change the results of later labs.

## Videos

A video course follows the book chapter by chapter, and each chapter's labs are run on screen from this repository. See `docs/VIDEOS.md` for the list of videos and the lab each chapter uses. The videos are on YouTube as the playlist [Cybersecurity from the Ground Up](https://www.youtube.com/playlist?list=PLdHZiz1jPvkw) and also as a Udemy course, *Cybersecurity from the Ground Up: Hands-On Labs*. The links are added in `docs/VIDEOS.md` as each one is published. The book and the labs work on their own without the videos.

## The code and the book

The Python files are the same code as in the book. If you find a difference between a file here and the book, please open an issue so it can be fixed in both places.

## Found a problem?

Open an issue at https://github.com/aazizk/cybersecurity-labs/issues and include:

- the chapter and step number from the book,
- the exact command you ran,
- the exact output or error, copied as text.

## Contact

Issues are best for bugs, because the answer helps the next reader. For anything else, email khan.abdulaziz+book@gmail.com.

## License

The code in this repository is released under the MIT License (see `LICENSE`). The text of the book is not covered by this license.
