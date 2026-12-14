#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Runs the volume rule on made-up data, so you can try it without an AWS account.
need python3
if [ -f events.json ]; then
  echo "events.json already exists (is it your own data?). Not overwriting it."
  exit 1
fi
cp sample-data/events.sample.json events.json
trap 'rm -f events.json' EXIT
echo "Running siem_rules.py on sample-data/events.sample.json"
python3 -B siem_rules.py
echo
echo "Expected: one burst, from ExampleScannerRole (three calls in the same second, one source IP)."
echo "That is a true positive at the PATTERN level and a false positive at the THREAT level:"
echo "an allowlist scoped to identity AND IP is what tunes it out."
