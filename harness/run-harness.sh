#!/usr/bin/env bash
# Orchestrator: runs the facts step and then every agent on one agent log.
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
log="${1:?usage: run-harness.sh <agent-log>}"

content="$(cat "$log")"
echo "log lines: $(printf '%s\n' "$content" | wc -l | tr -d ' ')"

echo "== facts"
REVIEW_HARNESS=1 "$here/facts.sh" "$log"

for agent in $(find "$here/agents" -name '*.sh'); do
  echo "== $(basename "$agent" .sh)"
  "$agent" "$log"
done
