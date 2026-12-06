#!/usr/bin/env bash
# Context Agent: writes the final review record for one agent log.
set -euo pipefail

log="${1:?usage: context.sh <agent-log>}"

# Same definition of a read as harness/facts.sh: "git show" is not a read.
reads=$(grep -c -E '^TOOL read ' "$log" || true)
printf 'review-record\treads=%s\n' "$reads"
