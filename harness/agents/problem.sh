#!/usr/bin/env bash
# Problem Agent: turns every FINDING line in the agent log into one problem.
set -euo pipefail

log="${1:?usage: problem.sh <agent-log>}"

{ grep -E '^FINDING ' "$log" || true; } | while read -r _ where text; do
  printf 'problem\t%s\t%s\n' "$where" "$text"
done
