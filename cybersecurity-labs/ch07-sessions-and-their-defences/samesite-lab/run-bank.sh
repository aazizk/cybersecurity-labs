#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh
FLASK="$(flask_bin)"

echo "Starting the cookie-setting bank on http://127.0.0.1:5010"
exec "$FLASK" --app samesite_bank run --host 127.0.0.1 --port 5010
