#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

NET=reconlab

addr() {  # container name -> its IP address on the lab network
  docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' "$1"
}

case "${1:-help}" in
  passive)
    need whois dig curl
    say "1a. whois example.com"
    whois example.com
    say "1b. dig NS example.com"
    dig NS example.com
    say "1c. dig A example.com"
    dig A example.com
    say "2. Is www.cloudflare.com behind a CDN? Look for 'server: cloudflare' and 'cf-ray'"
    curl -I https://www.cloudflare.com/
    ;;
  start)
    need docker
    say "3a. Private network"
    docker network create "$NET"
    say "3b. Real web server"
    docker run -d --name web --network "$NET" nginx
    say "3c. Mystery listener that sends one fixed line to everyone"
    docker run -d --name mystery --network "$NET" alpine sh -c 'while true; do echo "SERVICE READY v1.0" | nc -l -p 9999; done'
    sleep 2
    echo "web=$(addr web)  mystery=$(addr mystery)"
    ;;
  scan)
    need nmap
    WEB="$(addr web)"; MYSTERY="$(addr mystery)"
    say "4. Version detection on both services"
    nmap -sV -p 80 "$WEB"
    nmap -sV -p 9999 "$MYSTERY"
    echo
    echo "Expected: nginx and its version for port 80; port 9999 reported as unrecognised, with a fingerprint block."
    ;;
  confirm)
    need nmap nc
    MYSTERY="$(addr mystery)"
    say "5. Read the banner by hand, then scan a closed port"
    nc "$MYSTERY" 9999 || true
    nmap -p 9998 "$MYSTERY"
    echo "Expected: the banner line, then port 9998 reported as 'closed' (the container sent a reset)."
    ;;
  cleanup)
    docker rm -f web mystery
    docker network rm "$NET"
    ;;
  *)
    echo "Usage: ./lab.sh passive | start | scan | confirm | cleanup"
    echo "'passive' sends queries to public services about example.com and cloudflare.com only."
    ;;
esac
