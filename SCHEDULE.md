# Daily Auto-Sync Schedule Specification

This file documents the daily Git synchronization schedule bundled with this skill so any machine (and any AI assistant) that pulls this repository can immediately understand and enable it.

## Schedule Overview
- **Frequency:** Daily at **22:00** local time (`StartWhenAvailable` enabled on Windows so missed runs execute on next wake/login).
- **Task / Job Name (Windows):** `TechDeepDiveChallenge-DailySync`
- **Cron Marker (macOS / Linux):** `# tech-deep-dive-challenge-daily-sync` (`0 22 * * *`)
- **Log File (local, git-ignored):** `logs/sync.log`

## What Each Daily Run Does
1. Checks `git status --porcelain`.
2. **If changes exist:** stages all files (`git add -A`) and commits with message `chore(sync): auto-commit skill updates (YYYY-MM-DD HH:mm)`.
3. **Pulls latest updates:** runs `git pull --rebase origin main`. If a rebase conflict occurs, it safely aborts the rebase (`git rebase --abort`) and logs the error without leaving the repo broken.
4. **Pushes local commits:** if `HEAD` is ahead of `origin/main`, runs `git push origin main`.

## How to Activate on Any Machine

### Windows (PowerShell)
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\install-schedule.ps1
```
Optional flags:
- Change time: `.\scripts\install-schedule.ps1 -Time "21:30"`
- Test immediately: `.\scripts\install-schedule.ps1 -RunNow`
- Remove schedule: `.\scripts\install-schedule.ps1 -Uninstall`

### macOS / Linux (Bash)
```bash
chmod +x ./scripts/install-schedule.sh ./scripts/daily-sync.sh
./scripts/install-schedule.sh
```
Remove schedule:
```bash
./scripts/install-schedule.sh --uninstall
```

## Verify Status
- **Windows:** `Get-ScheduledTask -TaskName "TechDeepDiveChallenge-DailySync"`
- **macOS / Linux:** `crontab -l | grep tech-deep-dive-challenge`
- **Check sync history:** View `logs/sync.log`
