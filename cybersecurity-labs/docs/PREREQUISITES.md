# Prerequisites

Every command is written for **bash on Linux** or **WSL 2 on Windows**. Run `./check-prereqs.sh` from the repository root to see what you already have.

**One line for everything except Docker and the AWS CLI** (Ubuntu, Debian or WSL):

```bash
sudo apt update && sudo apt install -y nmap gobuster nikto tcpdump whois dnsutils jq python3-venv
```

Or install tools one at a time:

| Tool | Used in chapters | Install on Ubuntu, Debian or WSL |
|---|---|---|
| Python 3 and `python3-venv` | 5-8, 13, 14 | `sudo apt update && sudo apt install -y python3 python3-venv` |
| Docker | 1-6 | Follow Docker's own instructions for your system. On Windows with WSL 2, Docker Desktop with WSL integration works. |
| curl | 1-8 | `sudo apt install -y curl` |
| nmap | 3 | `sudo apt install -y nmap` |
| gobuster | 3 | `sudo apt install -y gobuster` |
| nikto | 4 | `sudo apt install -y nikto` |
| whois, dig | 3 | `sudo apt install -y whois dnsutils` |
| tcpdump, openssl, strings | 1 | `sudo apt install -y tcpdump openssl binutils` |
| jq | 11, 13 | `sudo apt install -y jq` |
| AWS CLI | 11-13 | Follow AWS's installation guide, then run `aws configure` for **an account you own** |
| A web browser | 5-7 | Chrome or Edge gives the results shown in the book. Firefox differs in one place (Chapter 7, SameSite). |

## Flask environment (chapters 5 to 8)

From the repository root:

```bash
./setup.sh
```

This creates `./venv` and installs Flask once. All the Flask labs share it. It can take up to 30 seconds and prints little until the end.

## AWS accounts

Chapters 11 to 13 touch a real AWS account. Use a personal sandbox account that you own. Do not use a shared or production account. Chapter 12's simulator labs create nothing at all.
