#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../../common/lib.sh

# Proves find_sequence() with two hand-built cases (PassRole then CreateFunction, 90 seconds vs 10 minutes apart).
need python3
python3 -B test_rules.py
echo "Expected output: 1, then 0."
