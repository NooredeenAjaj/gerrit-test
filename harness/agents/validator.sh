#!/usr/bin/env bash
# Validator: a finding must point at file:line, otherwise it is rejected.
set -euo pipefail

log="${1:?usage: validator.sh <agent-log>}"

{ grep -E '^FINDING ' "$log" || true; } | while read -r _ where _; do
  if [[ "$where" =~ ^[^:]+:[0-9]+$ ]]; then
    printf 'valid\t%s\n' "$where"
  else
    printf 'rejected\t%s\n' "$where"
  fi
done
