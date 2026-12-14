#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

need curl
echo "Trying every word in words.txt against the admin account..."
time (while read -r pw; do
  code=$(curl -s -o /dev/null -w '%{http_code}' -d 'username=admin' --data-urlencode "password=$pw" http://localhost:5006/login)
  echo "$pw -> $code"
  [ "$code" = 200 ] && break
done < words.txt)
echo
echo "Undefended: five guesses fail, the sixth (Summer2024!) returns 200, well under a second."
echo "With backoff (./run.sh fixed): the same loop takes about 31 seconds."
