#!/usr/bin/env bash
set -euo pipefail

# Installs (or removes) a daily cron job for daily-sync.sh on macOS / Linux.
# Usage:
#   ./scripts/install-schedule.sh           # Daily at 22:00
#   ./scripts/install-schedule.sh "0 21 * * *"
#   ./scripts/install-schedule.sh --uninstall

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SYNC_SCRIPT="$SCRIPT_DIR/daily-sync.sh"
MARKER="# tech-deep-dive-challenge-daily-sync"

chmod +x "$SYNC_SCRIPT"

if [[ "${1:-}" == "--uninstall" ]]; then
  (crontab -l 2>/dev/null | grep -v "$MARKER" || true) | crontab -
  echo "Removed cron job ($MARKER)."
  exit 0
fi

CRON_EXPR="${1:-0 22 * * *}"
CRON_LINE="$CRON_EXPR \"$SYNC_SCRIPT\" $MARKER"

(
  crontab -l 2>/dev/null | grep -v "$MARKER" || true
  echo "$CRON_LINE"
) | crontab -

echo "Installed daily cron job: $CRON_LINE"
