#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh
FLASK="$(flask_bin)"

# ./run-bank.sh          -> the bank trusts the session cookie alone (vulnerable)
# ./run-bank.sh fixed    -> the bank also requires the CSRF token
if [ "${1:-}" = "fixed" ]; then
  export FIXED=1
  echo "Starting the FIXED bank on http://127.0.0.1:5001"
else
  echo "Starting the VULNERABLE bank on http://127.0.0.1:5001"
fi
echo "Leave this window open. Stop with Ctrl+C. Restarting resets the email address."
exec "$FLASK" --app bank run --port 5001
