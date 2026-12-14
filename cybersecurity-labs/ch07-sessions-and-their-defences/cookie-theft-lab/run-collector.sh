#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# The "attacker's collector": Python's built-in server prints the address of every request,
# which is enough to see stolen data arrive.
need python3
mkdir -p collector
cd collector
echo "Collector listening on http://127.0.0.1:8000. Stolen cookies will show up here. Stop with Ctrl+C."
exec python3 -m http.server 8000
