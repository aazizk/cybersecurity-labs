#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

confirm() {  # confirm "question"   (set YES=1 to skip the question)
  [ "${YES:-}" = 1 ] && return 0
  read -r -p "$1 [y/N] " answer
  case "$answer" in y|Y) ;; *) echo "Cancelled."; exit 1 ;; esac
}

# Step 4: create ONE empty security group that exposes SSH, check that the filter finds it, then delete it.
need aws jq grep
say "Your AWS identity (check this is an account YOU OWN)"
aws sts get-caller-identity
confirm "Create a temporary empty security group named audit-test, with SSH open to the world, then delete it?"

SG="$(aws ec2 create-security-group --group-name audit-test --description "audit test" --query GroupId --output text)"
cleanup() {
  aws ec2 delete-security-group --group-id "$SG" >/dev/null 2>&1 \
    || echo "Could not delete it. Run: aws ec2 delete-security-group --group-name audit-test"
  rm -f sgs.json
}
trap cleanup EXIT

aws ec2 authorize-security-group-ingress --group-id "$SG" --protocol tcp --port 22 --cidr 0.0.0.0/0 >/dev/null
aws ec2 describe-security-groups --output json > sgs.json

say "Rerunning the filter. It should list $SG"
FOUND="$(jq -r -f open-sensitive-ports.jq sgs.json | sort -u)"
echo "$FOUND"
if echo "$FOUND" | grep -qx "$SG"; then
  echo "PASS: the check found the group you just exposed, so it is able to fail."
else
  echo "FAIL: the filter did NOT find the exposed group. Your filter is broken; do not trust a clean result from it."
fi
echo "Cleaning up the test group..."
