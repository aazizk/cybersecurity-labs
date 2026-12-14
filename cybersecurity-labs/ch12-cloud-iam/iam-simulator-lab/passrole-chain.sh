#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Proves the PassRole + CreateFunction chain by simulation only. Nothing is created or changed.
# The role and account number are placeholders; the role does not need to exist.
need aws

ROLE=arn:aws:iam::123456789012:role/lambda-report-role
SECRET=arn:aws:secretsmanager:us-east-1:123456789012:secret:report-db
POLICY='{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Action":["iam:PassRole","lambda:CreateFunction"],"Resource":"'"$ROLE"'"}]}'

say "Simulation 1: can the user read the secret directly?  (expect implicitDeny)"
aws iam simulate-custom-policy --policy-input-list "$POLICY" \
  --action-names secretsmanager:GetSecretValue --resource-arns "$SECRET" \
  --query 'EvaluationResults[].EvalDecision'

say "Simulation 2: can the user pass the role?  (expect allowed)"
aws iam simulate-custom-policy --policy-input-list "$POLICY" \
  --action-names iam:PassRole --resource-arns "$ROLE" \
  --query 'EvaluationResults[].EvalDecision'

say "Simulation 3: can the user create a function?  (expect implicitDeny, and it LOOKS like the path failed)"
aws iam simulate-custom-policy --policy-input-list "$POLICY" \
  --action-names lambda:CreateFunction --resource-arns "$ROLE" \
  --query 'EvaluationResults[].EvalDecision'

say "The fix to the TEST: CreateFunction acts on a function, not on the role ARN, so give it its own statement"
POLICY2='{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Action":"iam:PassRole","Resource":"'"$ROLE"'"},{"Effect":"Allow","Action":"lambda:CreateFunction","Resource":"*"}]}'
aws iam simulate-custom-policy --policy-input-list "$POLICY2" \
  --action-names lambda:CreateFunction --resource-arns '*' \
  --query 'EvaluationResults[].EvalDecision'
echo "Expected: allowed."
echo
echo "Conclusion: a user denied direct access to the secret can still create a function, pass it a role"
echo "that CAN read the secret, and have the function read it for them."
