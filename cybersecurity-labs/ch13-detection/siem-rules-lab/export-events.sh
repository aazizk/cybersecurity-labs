#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Exports 20 recent IAM-related CloudTrail events from an account YOU OWN into events.json
# and prints the four fields that matter for correlation. Read-only.
need aws jq
if [ -f events.json ] && [ "${1:-}" != "--overwrite" ]; then
  echo "events.json already exists. Run ./export-events.sh --overwrite to replace it."
  exit 1
fi
aws cloudtrail lookup-events \
  --lookup-attributes AttributeKey=EventSource,AttributeValue=iam.amazonaws.com \
  --max-results 20 --output json > events.json
jq -r '.Events[] | .CloudTrailEvent | fromjson | [.eventTime, .eventName, .sourceIPAddress, .userIdentity.arn] | @tsv' events.json
echo
echo "events.json contains real identity names, account numbers and IP addresses from your account."
echo "It is ignored by Git. Delete it when you have finished, and never publish it."
