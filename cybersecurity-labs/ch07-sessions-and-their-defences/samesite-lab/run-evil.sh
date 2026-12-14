#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh
FLASK="$(flask_bin)"

echo "Starting the attacker site on port 5011 (open it as http://localhost:5011/ in step 5)"
exec "$FLASK" --app samesite_evil run --host 127.0.0.1 --port 5011
