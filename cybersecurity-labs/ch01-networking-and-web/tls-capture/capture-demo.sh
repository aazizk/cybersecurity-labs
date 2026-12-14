#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# All-in-one version of Part 2. The book walks you through it with three terminals,
# which is better for learning. This script does the same thing in one window.
ME="$(id -un)"
mkdir -p work
cd work

case "${1:-help}" in
  plain)
    need python3 tcpdump curl strings sudo
    sudo -v   # ask for your password now, before anything runs in the background
    python3 -m http.server 8000 >/dev/null 2>&1 &
    SERVER=$!
    trap 'kill "$SERVER" 2>/dev/null || true' EXIT
    sudo timeout -s INT 8 tcpdump -i lo -Z "$ME" -w plain.pcap port 8000 >/dev/null 2>&1 &
    CAP=$!
    sleep 3
    curl -s -d 'user=alice&password=S3cret' http://localhost:8000/ >/dev/null || true
    sleep 1
    wait "$CAP" || true
    ls -l plain.pcap
    say "Searching the plain-HTTP capture for the password"
    strings plain.pcap | grep S3cret || echo "(not found)"
    ;;
  tls)
    need openssl tcpdump curl strings sudo
    sudo -v
    openssl req -x509 -newkey rsa:2048 -nodes -keyout key.pem -out cert.pem -days 1 -subj /CN=localhost >/dev/null 2>&1
    openssl s_server -key key.pem -cert cert.pem -accept 8443 -www </dev/null >/dev/null 2>&1 &
    SERVER=$!
    trap 'kill "$SERVER" 2>/dev/null || true' EXIT
    sudo timeout -s INT 8 tcpdump -i lo -Z "$ME" -w tls.pcap port 8443 >/dev/null 2>&1 &
    CAP=$!
    sleep 3
    curl -k --max-time 5 -d 'user=alice&password=S3cret' https://localhost:8443/ >/dev/null 2>&1 || true
    sleep 1
    wait "$CAP" || true
    ls -l tls.pcap
    say "Searching the TLS capture for the password"
    strings tls.pcap | grep S3cret || echo "(not found: the password was encrypted before it left the machine)"
    ;;
  cleanup)
    rm -f plain.pcap tls.pcap key.pem cert.pem
    echo "Removed the capture files and the throwaway certificate and key."
    ;;
  *)
    echo "Usage: ./capture-demo.sh plain | tls | cleanup"
    ;;
esac
