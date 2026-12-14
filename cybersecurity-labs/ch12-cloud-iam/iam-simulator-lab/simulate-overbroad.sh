#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Run 1: an overbroad policy (Allow * on *). Read-only: the simulator creates nothing.
need aws
aws iam simulate-custom-policy \
  --policy-input-list '{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Action":"*","Resource":"*"}]}' \
  --action-names s3:DeleteBucket iam:CreateUser ec2:TerminateInstances \
  --query 'EvaluationResults[].[EvalActionName,EvalDecision]' --output table
echo "Expected: all three allowed."
