#!/usr/bin/env bash
# Error Agent: reports every ERROR line, so a broken run is never silent.
set -euo pipefail

log="${1:?usage: error.sh <agent-log>}"

{ grep -E '^ERROR ' "$log" || true; } | while read -r _ text; do
  printf 'error\t%s\n' "$text"
done
