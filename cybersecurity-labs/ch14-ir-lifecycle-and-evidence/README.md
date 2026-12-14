# Chapter 14: The Incident Response Lifecycle and Evidence

Book section: **Try it yourself: collecting and tampering with evidence**

Runs on any Linux machine or WSL 2. No containers, no cloud account. Everything happens in a `work/` folder that the cleanup step deletes.

```bash
cd ch14-ir-lifecycle-and-evidence/evidence-lab
./lab.sh collect    # fake log, SHA-256 hash, custody record, working copy, original locked read-only (444)
./lab.sh tamper     # predict first! sed -i still changes the "protected" file and the hash changes
./lab.sh detect     # the recorded hash exposes the change (FAILED); the working copy still verifies (OK)
./lab.sh restore    # restore the original from the verified copy and check it again (OK)
./lab.sh cleanup
```

**What to take from it:** a read-only permission is not evidence protection; a hash recorded at collection is. The hash record itself must be stored where whoever can touch the evidence cannot touch it (a ticket, write-once storage, an email to the IR lead).
