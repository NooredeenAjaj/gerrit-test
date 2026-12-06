#!/usr/bin/env bash
# Orchestrator: runs the facts step and then every agent on one agent log.
set -euo pipefail
export LC_ALL=C  # same sorting and messages on every machine

here="$(cd "$(dirname "$0")" && pwd)"
log="${1:?usage: run-harness.sh <agent-log>}"

max_bytes=1000000
size=$(wc -c < "$log" | tr -d ' ')
if [ "$size" -gt "$max_bytes" ]; then
  echo "log too large: $size bytes (limit $max_bytes)" >&2
  exit 2
fi
echo "log lines: $(wc -l < "$log" | tr -d ' ')"

echo "== facts"
REVIEW_HARNESS=1 "$here/facts.sh" "$log"

for name in problem validator error context; do
  echo "== $name"
  "$here/agents/$name.sh" "$log"
done

echo "== report"
"$here/report.sh" "$log"
