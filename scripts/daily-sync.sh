#!/usr/bin/env bash
set -euo pipefail

# Daily auto-sync script for tech-deep-dive-challenge (macOS / Linux)
# 1. Commits local changes if any exist
# 2. Pulls updates with --rebase
# 3. Pushes local commits to origin

BRANCH="${1:-main}"
REMOTE="${2:-origin}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"
LOG_DIR="$REPO_ROOT/logs"
LOG_FILE="$LOG_DIR/sync.log"

mkdir -p "$LOG_DIR"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" | tee -a "$LOG_FILE"
}

cd "$REPO_ROOT"
log "=== Starting daily sync ==="

REMOTE_URL="$(git remote get-url "$REMOTE" 2>/dev/null || true)"

if [[ -n "$(git status --porcelain)" ]]; then
  git add -A
  COMMIT_MSG="chore(sync): auto-commit skill updates ($(date '+%Y-%m-%d %H:%M'))"
  git commit -m "$COMMIT_MSG" >>"$LOG_FILE" 2>&1
  log "Committed local changes."
else
  log "Working tree clean. No local changes to commit."
fi

if [[ -n "$REMOTE_URL" ]]; then
  log "Pulling updates from $REMOTE/$BRANCH..."
  if ! git pull --rebase "$REMOTE" "$BRANCH" >>"$LOG_FILE" 2>&1; then
    log "ERROR during git pull --rebase. Aborting rebase."
    git rebase --abort >/dev/null 2>&1 || true
    exit 1
  fi

  AHEAD_COUNT="$(git rev-list --count "$REMOTE/$BRANCH..HEAD" 2>/dev/null || echo 0)"
  if [[ "$AHEAD_COUNT" -gt 0 ]]; then
    log "Pushing $AHEAD_COUNT commit(s) to $REMOTE/$BRANCH..."
    git push "$REMOTE" "$BRANCH" >>"$LOG_FILE" 2>&1
    log "Push succeeded."
  else
    log "Already up to date with $REMOTE/$BRANCH."
  fi
else
  log "No remote '$REMOTE' configured yet. Local commit only."
fi

log "=== Daily sync completed ==="
