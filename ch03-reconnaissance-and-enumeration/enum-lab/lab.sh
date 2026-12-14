#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

PORT="${PORT:-8081}"
NAME=enumweb

case "${1:-help}" in
  start)
    need docker
    docker run -d --name "$NAME" -p "$PORT:80" -v "$PWD/default.conf:/etc/nginx/conf.d/default.conf:ro" nginx
    sleep 2
    echo "Server up on http://localhost:$PORT/ ( /admin is blocked by default.conf )"
    ;;
  status-codes)
    need curl
    for p in "" admin missing; do
      say "HEAD /$p"
      curl -I "http://localhost:$PORT/$p"
    done
    echo
    echo "Expected: 200, 403, 404. Compare Content-Length on the last two: they match."
    ;;
  gobuster)
    need gobuster
    gobuster dir -u "http://localhost:$PORT/" -w words.txt
    echo "Expected: only /admin (403). gobuster hides 404 responses by default."
    ;;
  nmap)
    need nmap
    nmap -sC -sV -p "$PORT" localhost
    echo "Check any http-open-proxy finding by hand before believing it."
    ;;
  cleanup)
    docker rm -f "$NAME"
    ;;
  *)
    echo "Usage: [PORT=8082] ./lab.sh start | status-codes | gobuster | nmap | cleanup"
    ;;
esac
