#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Step 6 uses the Chapter 6 bank with the CSRF token check turned on. The file is in this repository,
# so there is nothing to copy. Stop the two apps above first, then run this in Terminal 1.
FLASK="$(flask_bin)"
cd ../../ch06-request-forgery/csrf-lab
export FIXED=1
echo "Starting the Chapter 6 bank with FIXED=1 on http://127.0.0.1:5001. Stop with Ctrl+C."
exec "$FLASK" --app bank run --port 5001
