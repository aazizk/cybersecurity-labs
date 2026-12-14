#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Optional: which roles in YOUR account trust the Lambda service, and so could be used this way?
need aws
aws iam list-roles --query "Roles[?contains(to_string(AssumeRolePolicyDocument), 'lambda.amazonaws.com')].RoleName"
