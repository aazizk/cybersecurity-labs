# Chapter 11: Cloud Fundamentals and Misconfigurations

Book sections: **Try it yourself: why a bucket stays private** and **Try it yourself: auditing security groups for open ports**

**These labs use a real AWS account. Use only an account you own, such as a personal sandbox.** You need the AWS command-line tool configured with credentials for that account, and `jq` for the second lab. Both labs ask for confirmation before they create or change anything. Set `YES=1` to skip the questions.

## `bucket-private-lab/`

Never makes anything public. It creates one empty bucket and shows the account-level guardrail blocking you.

```bash
cd ch11-cloud-fundamentals-and-misconfigurations/bucket-private-lab
./lab.sh create              # shows your identity, creates a private bucket, shows the 4 Block Public Access flags (all true)
./lab.sh disable-bucket-bpa  # turns the bucket-level flags off (all false)
./lab.sh account-bpa         # turns the account-level setting ON (asks first; see the warning below)
./lab.sh try-public-policy   # attaches a Principal:* policy... and the attempt FAILS (BlockPublicPolicy)
./lab.sh cleanup             # deletes the bucket and local files; leaves the account-level setting on
```

**Warning for `account-bpa`:** account-level Block Public Access is the secure default, but if any bucket in that account is *meant* to be public (for example a static website), turning it on can break it. Use a personal sandbox.

The bucket name is saved to a small hidden file, `.bucket-name`, so you can run each step in a separate command.

## `sg-audit-lab/`

Files: `open-sensitive-ports.jq` (the filter from the book, kept in its own file) and two scripts.

```bash
cd ch11-cloud-fundamentals-and-misconfigurations/sg-audit-lab
./audit.sh              # steps 1-3, read-only: export, filter, cross-check with grep
./prove-it-can-fail.sh  # step 4: creates and deletes ONE empty test group to prove the filter can find something
```

`prove-it-can-fail.sh` needs a default VPC in your region. It always tries to delete the test group when it finishes. If that fails it tells you the exact command to run.

**What to take from it:** zero matches deserves suspicion before relief. A check only counts if it could have failed.
