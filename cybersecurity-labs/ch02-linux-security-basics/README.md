# Chapter 2: Linux Security Basics

Book section: **Try it yourself: from a writable script to root**

A throwaway Ubuntu container with a root cron job that runs a world-writable script. A low-privilege user adds one harmless line (`id > /tmp/proof.txt`) and cron runs it as root. Nothing on your own machine changes. Chapter 9 explains what an attacker does with the same flaw.

```bash
cd ch02-linux-security-basics/cron-privesc-lab
./lab.sh setup      # 1a-1c: container, cron, user alice, the vulnerable script and job
./lab.sh inspect    # 2: shows the job runs as root and the script is -rwxrwxrwx
./lab.sh attack     # 3: alice appends a line; waits ~70 s; proof file shows uid=0(root)
./lab.sh fix        # 4: chmod 755; alice's next write is denied
./lab.sh variant    # 5: job runs as alice instead; proof shows alice, not root
./lab.sh cleanup    # removes the container and everything in it
```

The pauses are cron waiting for its next minute. They are not a hang.

**What to take from it:** a writable script alone gives only the privileges of whoever runs it. Both conditions (writable by others, run by root) must hold for escalation to root.
