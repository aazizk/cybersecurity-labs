# Chapter 13: Detection

Book sections: **triaging a cluster in CloudTrail data**, **building the volume rule** and **adding `find_sequence()`**

Only Python 3 is needed for the rules. Exporting real data needs the AWS command-line tool and `jq`, and an account you own.

## `siem-rules-lab/`

| File | Purpose |
|---|---|
| `siem_rules.py` | The finished detection code: `parse_event`, `group_events`, `find_bursts` (volume rule) and `find_sequence` (sequence rule) |
| `test_rules.py` | Two hand-built cases that prove `find_sequence` fires when it should and stays silent when it should |
| `export-events.sh` | Exports 20 real IAM events from your own account into `events.json` |
| `sample-data/events.sample.json` | Made-up events in the same format, so you can try the rule with no AWS account |
| `run-on-sample.sh` | Runs the volume rule on the sample data |
| `run-tests.sh` | Runs `test_rules.py` |

```bash
cd ch13-detection/siem-rules-lab
./run-on-sample.sh     # volume rule on made-up data: flags the scanner role's three-calls-in-one-second burst
./run-tests.sh         # prints 1, then 0
```

To use your own data instead (optional):

```bash
./export-events.sh     # writes events.json
python3 siem_rules.py  # runs the volume rule on it
```

`events.json` holds real identity names, account numbers and IP addresses, and Git is set to ignore it. **Never commit or publish it.** Delete it when you finish.

The book builds the file function by function, so `siem_rules.py` here is the finished result. It is worth rebuilding it yourself from the book to learn it.

To try the sequence rule against real data from the Python prompt, call `find_sequence(events, "PassRole", "CreateFunction")` on the parsed events. An empty result on data that could never trigger the rule proves nothing, which is why `test_rules.py` exists.
