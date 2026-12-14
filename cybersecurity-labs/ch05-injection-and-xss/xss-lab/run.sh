#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh
FLASK="$(flask_bin)"

# ./run.sh          -> vulnerable version (data marked |safe)
# ./run.sh fixed    -> fixed version (Flask escapes the data)
if [ "${1:-}" = "fixed" ]; then
  export FIXED=1
  echo "Starting the FIXED app on http://localhost:5050"
else
  echo "Starting the VULNERABLE app on http://localhost:5050"
fi
echo "Leave this window open. Use your browser for the attacks. Stop with Ctrl+C."
exec "$FLASK" --app app run --port 5050
