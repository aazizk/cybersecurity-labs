#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Run 2: s3:GetObject on one named bucket only. Predict the result before you run it.
need aws
aws iam simulate-custom-policy \
  --policy-input-list '{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Action":"s3:GetObject","Resource":"arn:aws:s3:::example-bucket/*"}]}' \
  --action-names s3:GetObject s3:DeleteBucket iam:CreateUser ec2:TerminateInstances \
  --resource-arns 'arn:aws:s3:::example-bucket/report.txt' \
  --query 'EvaluationResults[].[EvalActionName,EvalDecision]' --output table
echo "Expected: GetObject allowed; the other three implicitDeny."
