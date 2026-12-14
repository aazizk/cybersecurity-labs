#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

confirm() {  # confirm "question"   (set YES=1 to skip the question)
  [ "${YES:-}" = 1 ] && return 0
  read -r -p "$1 [y/N] " answer
  case "$answer" in y|Y) ;; *) echo "Cancelled."; exit 1 ;; esac
}

need aws
STATE=.bucket-name
REGION=us-east-1

bucket() {
  [ -f "$STATE" ] || { echo "No bucket yet. Run ./lab.sh create first." >&2; exit 1; }
  cat "$STATE"
}

case "${1:-help}" in
  create)
    say "Your AWS identity (check this is an account YOU OWN)"
    aws sts get-caller-identity
    confirm "Create ONE empty, private S3 bucket in this account?"
    BUCKET="lab-bpa-test-$RANDOM$RANDOM"
    echo "$BUCKET" > "$STATE"
    aws s3api create-bucket --bucket "$BUCKET" --region "$REGION"
    say "Baseline: all four Block Public Access settings should be true"
    aws s3api get-public-access-block --bucket "$BUCKET"
    ;;
  disable-bucket-bpa)
    BUCKET="$(bucket)"
    say "2. Turn OFF Block Public Access on the bucket (all four flags become false)"
    aws s3api put-public-access-block --bucket "$BUCKET" \
      --public-access-block-configuration BlockPublicAcls=false,IgnorePublicAcls=false,BlockPublicPolicy=false,RestrictPublicBuckets=false
    aws s3api get-public-access-block --bucket "$BUCKET"
    ;;
  account-bpa)
    ACCOUNT="$(aws sts get-caller-identity --query Account --output text)"
    echo "This turns ON account-level Block Public Access for account $ACCOUNT."
    echo "It is the secure default. If any bucket in this account is MEANT to be public, this can break it."
    confirm "Only continue on a personal sandbox. Turn it on?"
    aws s3control put-public-access-block --account-id "$ACCOUNT" \
      --public-access-block-configuration BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true
    echo "Account-level Block Public Access is on."
    ;;
  try-public-policy)
    BUCKET="$(bucket)"
    sed "s/BUCKETNAME/$BUCKET/" policy.template.json > policy.json
    say "4. Try to attach a public policy (Principal * with s3:GetObject)"
    if aws s3api put-bucket-policy --bucket "$BUCKET" --policy file://policy.json; then
      echo "The policy WAS attached. Account-level Block Public Access is not on. Run ./lab.sh account-bpa first."
    else
      echo
      echo "Expected: the command failed because public policies are blocked (BlockPublicPolicy),"
      echo "even though you turned the bucket-level setting off. The account level overrides the bucket."
    fi
    ;;
  cleanup)
    BUCKET="$(bucket)"
    aws s3api delete-bucket --bucket "$BUCKET"
    rm -f policy.json "$STATE"
    say "Bucket names in the account (the lab bucket should NOT be listed)"
    aws s3api list-buckets --query 'Buckets[].Name'
    echo "The account-level setting is left on, because that is the secure default."
    ;;
  *)
    echo "Usage: ./lab.sh create | disable-bucket-bpa | account-bpa | try-public-policy | cleanup"
    echo "Use only an AWS account you own. Set YES=1 to skip the confirmation questions."
    ;;
esac
