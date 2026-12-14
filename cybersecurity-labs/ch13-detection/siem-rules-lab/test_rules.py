from datetime import datetime, timedelta
from siem_rules import find_sequence

t0 = datetime(2026, 1, 1, 12, 0, 0)
who, ip = "arn:aws:iam::123456789012:user/bob", "203.0.113.5"

close = [(t0, "PassRole", who, ip), (t0 + timedelta(seconds=90), "CreateFunction", who, ip)]
far = [(t0, "PassRole", who, ip), (t0 + timedelta(minutes=10), "CreateFunction", who, ip)]

print(len(find_sequence(close, "PassRole", "CreateFunction")))   # expect 1
print(len(find_sequence(far, "PassRole", "CreateFunction")))     # expect 0
