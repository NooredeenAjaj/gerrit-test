#!/usr/bin/env bash
# Review harness, step 1: deterministic facts.
# Reads one agent log and prints facts that can be computed without a model.
# Opt-in: does nothing unless REVIEW_HARNESS=1.
set -euo pipefail

if [ "${REVIEW_HARNESS:-0}" != "1" ]; then
  echo "review harness is off (set REVIEW_HARNESS=1 to enable)" >&2
  exit 0
fi

log="${1:?usage: facts.sh <agent-log>}"

count() { grep -c -E "$1" "$log" || true; }

reads=$(count '^TOOL (read|git show) ')
changed=$(count '^CHANGED ')
greps=$(count '^TOOL grep ')
findings=$(count '^FINDING ')

printf '{\n'
printf '  "reads": %s,\n' "$reads"
printf '  "changed_files": %s,\n' "$changed"
printf '  "greps": %s,\n' "$greps"
printf '  "findings": %s\n' "$findings"
printf '}\n'
