#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh
FLASK="$(flask_bin)"

# ./run.sh          -> backoff counter keyed by USERNAME (the spray beats it)
# ./run.sh ip       -> backoff counter keyed by SOURCE IP (the spray is slowed to a crawl)
export KEYBY="${1:-user}"
case "$KEYBY" in user|ip) ;; *) echo "Usage: ./run.sh [user|ip]"; exit 1 ;; esac
echo "Starting the target with the backoff counter keyed by: $KEYBY   (http://localhost:5007)"
echo "Leave this window open and run ./spray.sh in a second terminal. Stop with Ctrl+C."
exec "$FLASK" --app spray_target run --port 5007
