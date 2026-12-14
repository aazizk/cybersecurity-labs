#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh
FLASK="$(flask_bin)"

# ./run.sh          -> no defence
# ./run.sh fixed    -> exponential backoff per username, capped at 16 seconds
if [ "${1:-}" = "fixed" ]; then
  export FIXED=1
  echo "Starting the target WITH exponential backoff on http://localhost:5006"
else
  echo "Starting the undefended target on http://localhost:5006"
fi
echo "Leave this window open and run ./attack.sh in a second terminal. Stop with Ctrl+C."
exec "$FLASK" --app login_target run --port 5006
