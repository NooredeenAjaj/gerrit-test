#!/usr/bin/env bash
# Final report: one short summary line for one agent log.
set -euo pipefail

log="${1:?usage: report.sh <agent-log>}"

findings=$(grep -c -E '^FINDING ' "$log" || true)
errors=$(grep -c -E '^ERROR ' "$log" || true)
echo "review of $(basename "$log"): $findings finding(s), $errors error(s)"
