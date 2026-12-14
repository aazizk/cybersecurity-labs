#!/usr/bin/env bash
# Shows which tools you have and which chapters need the missing ones.

# These scripts must be RUN (./check-prereqs.sh), not sourced (. ./check-prereqs.sh or source check-prereqs.sh).
if [ "${BASH_SOURCE[0]}" != "$0" ]; then
  echo "Run this script, do not source it:  ./check-prereqs.sh" >&2
  return 1 2>/dev/null || exit 1
fi
cd "$(dirname "$0")"

check() {  # tool  chapters
  if command -v "$1" >/dev/null 2>&1; then
    printf '  [ok]      %-10s (chapters: %s)\n' "$1" "$2"
  else
    printf '  [MISSING] %-10s (chapters: %s)\n' "$1" "$2"
  fi
}

echo "Tools used by the labs:"
check python3  "5-8, 13, 14"
check docker   "1-6"
check curl     "1-8"
check nmap     "3"
check gobuster "3"
check nikto    "4"
check tcpdump  "1"
check openssl  "1"
check strings  "1"
check whois    "3"
check dig      "3"
check jq       "11, 13"
check aws      "11, 12, 13 (an AWS account you own)"
check sha256sum "14"

if [ -x venv/bin/flask ]; then
  echo "  [ok]      Flask virtual environment (./venv)"
else
  echo "  [MISSING] Flask virtual environment: run ./setup.sh (needed for chapters 5-8)"
fi
