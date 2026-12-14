#!/usr/bin/env bash
# Creates ./venv and installs Flask. The Flask labs in chapters 5 to 8 share this one environment.

# These scripts must be RUN (./setup.sh), not sourced (. ./setup.sh or source setup.sh).
if [ "${BASH_SOURCE[0]}" != "$0" ]; then
  echo "Run this script, do not source it:  ./setup.sh" >&2
  return 1 2>/dev/null || exit 1
fi
set -euo pipefail
cd "$(dirname "$0")"

command -v python3 >/dev/null || { echo "python3 was not found. Install Python 3 first."; exit 1; }

if [ ! -x venv/bin/pip ]; then
  python3 -m venv --clear venv || {
    echo "Could not create the virtual environment."
    echo "On Ubuntu, Debian or WSL, run:  sudo apt update && sudo apt install -y python3-venv"
    echo "Then run ./setup.sh again."
    exit 1
  }
fi

venv/bin/pip install flask
echo
echo "Done. Flask is installed in $(pwd)/venv"
