#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Works on any Linux machine or WSL 2. No containers, no cloud account.
# Everything happens in the ./work folder next to this script.
need sha256sum sed cp
mkdir -p work
cd work

case "${1:-help}" in
  collect)
    say "1b. Write the fake log that stands in for the cron incident"
    printf 'Jan 10 02:14:55 sshd: Accepted publickey for alice\nJan 10 02:15:10 sudo: alice : chmod 777 /opt/scripts/backup.sh\nJan 10 02:16:00 CRON: (root) CMD (/opt/scripts/backup.sh)\n' > auth-evidence.log
    say "1c. Compute the hash and save it"
    sha256sum auth-evidence.log | tee evidence.sha256
    say "2a. Record custody"
    echo "$(date -u +%FT%TZ) collector=$(id -un) item=auth-evidence.log source=lab sha256=$(cut -d' ' -f1 evidence.sha256)" >> custody.log
    cat custody.log
    say "2b. Make the working copy, 2c. lock the original"
    cp auth-evidence.log working-copy.log
    chmod 444 auth-evidence.log
    say "2d. Compare the two hashes"
    sha256sum auth-evidence.log working-copy.log
    echo "Both hashes are identical. From now on, analyse only the working copy."
    ;;
  tamper)
    echo "Predict first: will the read-only permission (444) stop this?"
    say "3a. Try to change the 'protected' original"
    set +e
    sed -i 's/02:14:55/02:14:56/' auth-evidence.log
    echo "exit code: $?"
    set -e
    say "3c. Hash it again"
    sha256sum auth-evidence.log
    echo "It succeeded and the hash changed. sed -i writes a temporary file and renames it over the original,"
    echo "which needs permission on the DIRECTORY, not the file. chmod is not evidence protection."
    ;;
  detect)
    say "4a. Check the original against the hash recorded at collection"
    sha256sum -c evidence.sha256 || true
    say "4b. Check the untouched working copy against the same hash"
    sed 's/auth-evidence.log/working-copy.log/' evidence.sha256 | sha256sum -c
    echo "Expected: FAILED for the original, OK for the working copy."
    ;;
  restore)
    say "4c. Restore the original from the verified copy"
    cp -f working-copy.log auth-evidence.log
    say "4d. Check it again"
    sha256sum -c evidence.sha256
    echo "Expected: OK."
    ;;
  cleanup)
    cd ..
    rm -rf work
    echo "Removed the work folder."
    ;;
  *)
    echo "Usage: ./lab.sh collect | tamper | detect | restore | cleanup   (run them in that order)"
    ;;
esac
