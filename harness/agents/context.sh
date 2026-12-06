#!/usr/bin/env bash
# Context Agent: writes the final review record for one agent log.
set -euo pipefail

log="${1:?usage: context.sh <agent-log>}"

reads=$(grep -c -E '^TOOL (read|git show) ' "$log" || true)
printf 'review-record\treads=%s\n' "$reads"
