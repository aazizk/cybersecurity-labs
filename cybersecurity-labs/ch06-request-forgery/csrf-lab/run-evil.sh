#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh
FLASK="$(flask_bin)"

echo "Starting the attacker site on http://127.0.0.1:5002 (run this in a second terminal)"
echo "Pages: /form (HTML form attack) and /json (fetch() attack)"
exec "$FLASK" --app evil run --port 5002
