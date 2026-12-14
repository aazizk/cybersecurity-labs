import json
from datetime import datetime

def parse_event(record):
    """Return (time, event_name, identity_arn, source_ip) from one lookup-events record."""
    detail = json.loads(record["CloudTrailEvent"])      # a JSON *string* inside the record
    when = datetime.fromisoformat(detail["eventTime"].replace("Z", "+00:00"))
    arn = detail.get("userIdentity", {}).get("arn", "unknown")
    return (when, detail["eventName"], arn, detail.get("sourceIPAddress", "unknown"))

def group_events(events):
    groups = {}
    for ev in events:
        groups.setdefault((ev[2], ev[3]), []).append(ev)   # key: (identity, source_ip)
    return groups

def find_bursts(groups, window_seconds=300, threshold=3):
    bursts = []
    for key, evs in groups.items():
        evs = sorted(evs, key=lambda e: e[0])
        i = 0
        while i < len(evs):
            window_start = evs[i][0]
            j = i
            while j < len(evs) and (evs[j][0] - window_start).total_seconds() <= window_seconds:
                j += 1
            if j - i >= threshold:
                bursts.append((key, evs[i:j]))
            i = j                                          # jump past everything the window consumed
    return bursts

def find_sequence(events, first, second, window_seconds=300):
    matches = []
    by_identity = {}
    for ev in sorted(events, key=lambda e: e[0]):
        by_identity.setdefault(ev[2], []).append(ev)
    for arn, evs in by_identity.items():
        for i in range(len(evs)):
            if evs[i][1] != first:
                continue
            window_start = evs[i][0]
            for j in range(i + 1, len(evs)):
                if (evs[j][0] - window_start).total_seconds() > window_seconds:
                    break
                if evs[j][1] == second:
                    matches.append((evs[i], evs[j]))
                    break
    return matches


if __name__ == "__main__":
    records = json.load(open("events.json"))["Events"]
    events = [parse_event(r) for r in records]
    for key, evs in find_bursts(group_events(events)):
        print(key, [e[1] for e in evs])
