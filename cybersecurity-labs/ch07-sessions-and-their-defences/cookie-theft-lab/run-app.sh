#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh
FLASK="$(flask_bin)"

# ./run-app.sh          -> session cookie readable by JavaScript (vulnerable)
# ./run-app.sh fixed    -> session cookie is HttpOnly
if [ "${1:-}" = "fixed" ]; then
  export FIXED=1
  echo "Starting the FIXED app (HttpOnly cookie) on http://127.0.0.1:5004"
else
  echo "Starting the VULNERABLE app on http://127.0.0.1:5004"
fi
echo "Leave this window open. Restarting wipes the guestbook. Stop with Ctrl+C."
exec "$FLASK" --app steal run --port 5004
