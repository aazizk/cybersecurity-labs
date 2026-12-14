# Chapter 12: Cloud IAM

Book sections: **Try it yourself: simulating policies** and **Try it yourself: proving the chain by simulation**

These labs use `aws iam simulate-custom-policy`, which only evaluates a policy document. **It creates and changes nothing in the account**, so there is nothing to clean up. You still need the AWS command-line tool set up with credentials for an account you own.

```bash
cd ch12-cloud-iam/iam-simulator-lab
./simulate-overbroad.sh          # Run 1: Allow * on *  -> all three risky actions allowed
./simulate-least-privilege.sh    # Run 2: GetObject on one bucket -> only that one allowed, rest implicitDeny
./passrole-chain.sh              # the PassRole + CreateFunction chain, four simulations
./list-lambda-roles.sh           # optional: roles in your account that trust Lambda
```

**If you see `InvalidInput: invalid content`:** the scripts pass the policy as an inline JSON string on purpose. Passing `--policy-input-list file://policy.json` can fail with that vague error even when the JSON is valid.

**What to take from it:** `PassRole` plus `CreateFunction` lets a user borrow a role's permissions without holding them. The real control is restricting who can pass which roles, not tightening the role itself.
