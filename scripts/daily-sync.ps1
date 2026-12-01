<#
.SYNOPSIS
    Daily auto-sync script for tech-deep-dive-challenge skill repository.
.DESCRIPTION
    1. Checks if there are local changes; if yes, stages and commits them.
    2. Runs `git pull --rebase` from origin to fetch updates from other machines.
    3. Pushes local commits to origin if the branch is ahead.
    All actions are recorded in logs/sync.log (ignored by Git).
#>

param(
    [string]$Branch = "main",
    [string]$Remote = "origin"
)

$ErrorActionPreference = "Continue"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$LogDir = Join-Path $RepoRoot "logs"
$LogFile = Join-Path $LogDir "sync.log"

if (-not (Test-Path $LogDir)) {
    New-Item -ItemType Directory -Path $LogDir -Force | Out-Null
}

function Write-Log {
    param([string]$Message)
    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $Line = "[$Timestamp] $Message"
    Add-Content -Path $LogFile -Value $Line
    Write-Output $Line
}

Push-Location $RepoRoot
try {
    Write-Log "=== Starting daily sync ==="

    # Ensure remote exists before attempting pull/push
    $RemoteUrl = git remote get-url $Remote 2>$null
    if (-not $RemoteUrl) {
        Write-Log "No remote '$Remote' configured yet. Checking local commit only."
    }

    # 1. Commit local changes if dirty
    $Changes = git status --porcelain
    if ($Changes) {
        $CommitDate = Get-Date -Format "yyyy-MM-dd HH:mm"
        git add -A | Out-Null
        $CommitMsg = "chore(sync): auto-commit skill updates ($CommitDate)"
        $CommitOut = git commit -m $CommitMsg 2>&1
        Write-Log "Committed local changes: $CommitOut"
    }
    else {
        Write-Log "Working tree clean. No local changes to commit."
    }

    # 2. Pull & Push if remote is configured
    if ($RemoteUrl) {
        Write-Log "Pulling updates from $Remote/$Branch..."
        $PullOut = git pull --rebase $Remote $Branch 2>&1
        if ($LASTEXITCODE -ne 0) {
            Write-Log "ERROR during git pull --rebase: $PullOut"
            Write-Log "Aborting rebase to keep repo clean. Resolve manually."
            git rebase --abort 2>$null | Out-Null
            exit 1
        }
        Write-Log "Pull result: $PullOut"

        # Check if ahead of remote
        $AheadCount = git rev-list --count "$Remote/$Branch..HEAD" 2>$null
        if ([int]$AheadCount -gt 0) {
            Write-Log "Pushing $AheadCount commit(s) to $Remote/$Branch..."
            $PushOut = git push $Remote $Branch 2>&1
            if ($LASTEXITCODE -ne 0) {
                Write-Log "ERROR during git push: $PushOut"
                exit 1
            }
            Write-Log "Push succeeded: $PushOut"
        }
        else {
            Write-Log "Already up to date with $Remote/$Branch. Nothing to push."
        }
    }

    Write-Log "=== Daily sync completed ==="
}
finally {
    Pop-Location
}
