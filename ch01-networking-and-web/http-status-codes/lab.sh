#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

PORT="${PORT:-8100}"
NAME=web

case "${1:-help}" in
  start)
    need docker
    docker run -d --name "$NAME" -p "$PORT:80" nginx
    sleep 2
    docker exec "$NAME" mkdir -p /usr/share/nginx/html/empty
    echo "Server is up on http://localhost:$PORT/ (an empty folder exists at /empty/)"
    ;;
  requests)
    need curl
    for p in "" "missing" "empty/"; do
      say "GET /$p"
      curl -sv -o /dev/null "http://localhost:$PORT/$p" 2>&1 | grep -E '^(> |< )' || true
    done
    echo
    echo "Expected: 200 for /, 404 for /missing, 403 for /empty/."
    echo "The page bodies are hidden here. Run the curl -v commands from the book to see them."
    ;;
  cleanup)
    docker rm -f "$NAME"
    ;;
  *)
    echo "Usage: [PORT=8200] ./lab.sh start | requests | cleanup"
    echo "PORT is the port on your machine. Change it if 8100 is already in use."
    ;;
esac
