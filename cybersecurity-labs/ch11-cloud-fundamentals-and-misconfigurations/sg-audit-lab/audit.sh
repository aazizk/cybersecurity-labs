#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Steps 1-3: read-only. Exports every security group, filters, then cross-checks with a different method.
need aws jq grep
say "1. Export every security group (read-only)"
aws ec2 describe-security-groups --output json > sgs.json
echo "Groups exported: $(jq '.SecurityGroups | length' sgs.json)"

say "2. Groups open to 0.0.0.0/0 on a sensitive port"
jq -r -f open-sensitive-ports.jq sgs.json | sort -u

say "3. Cross-check: count the literal string 0.0.0.0/0 (no filtering logic at all)"
grep -c '0.0.0.0/0' sgs.json || true

echo
echo "Do not trust a clean result yet. Two different methods agreeing is what earns the conclusion."
echo "Next, prove your check CAN fail: ./prove-it-can-fail.sh"
