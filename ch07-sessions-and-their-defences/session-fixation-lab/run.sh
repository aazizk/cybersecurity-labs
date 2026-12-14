#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh
FLASK="$(flask_bin)"

# ./run.sh          -> vulnerable (accepts a session ID from the URL; never issues a new one at login)
# ./run.sh fixed    -> fixed (cookie only; brand-new ID at login)
if [ "${1:-}" = "fixed" ]; then
  export FIXED=1
  echo "Starting the FIXED app on http://localhost:5003"
else
  echo "Starting the VULNERABLE app on http://localhost:5003"
fi
echo "Leave this window open and run ./attack.sh in a second terminal. Stop with Ctrl+C."
exec "$FLASK" --app fixation run --port 5003
