#!/usr/bin/env bash
# Proves each rule fires on bad copy and stays quiet on clean copy. Needs vale on the PATH.
set -uo pipefail
T="$(cd "$(dirname "$0")" && pwd)"; R="$T/.."
fail=0
out="$(cd "$R" && vale --config .vale.ini --minAlertLevel=suggestion --output=JSON tests/bad.md 2>/dev/null)"
for rule in Tells CorporateSlop Swagger Brag StatusLabels Dashes Plain AmericanEnglish Headlines Intensifiers; do
  if echo "$out" | grep -q "\"AIWriting.$rule\""; then echo "ok    AIWriting.$rule fires"; else echo "MISS  AIWriting.$rule did not fire"; fail=1; fi
done
n="$(cd "$R" && vale --config .vale.ini --minAlertLevel=suggestion --output=JSON tests/good.md 2>/dev/null | python3 -c 'import json,sys; d=json.load(sys.stdin); print(sum(len(v) for v in d.values()))')"
if [ "$n" = "0" ]; then echo "ok    clean copy: 0 alerts"; else echo "FAIL  clean copy raised $n alerts"; fail=1; fi
exit $fail
