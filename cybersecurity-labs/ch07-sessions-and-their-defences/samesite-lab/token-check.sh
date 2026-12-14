#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Step 6: send a request that has the session cookie but no CSRF token. Run in Terminal 3.
need curl
curl -s -c jar.txt http://127.0.0.1:5001/ -o /dev/null
echo -n "POST /change-email with the cookie but no token -> HTTP "
curl -s -b jar.txt -d 'email=x@example.com' -w '%{http_code}\n' http://127.0.0.1:5001/change-email
rm -f jar.txt
echo "Expected: 403. The token check runs on every request."
