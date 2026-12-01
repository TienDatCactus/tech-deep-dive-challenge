<#
.SYNOPSIS
    Installs (or removes) a daily Windows Task Scheduler job to run daily-sync.ps1.
.EXAMPLE
    .\scripts\install-schedule.ps1
    .\scripts\install-schedule.ps1 -Time "22:30"
    .\scripts\install-schedule.ps1 -Uninstall
#>

param(
    [string]$TaskName = "TechDeepDiveChallenge-DailySync",
    [string]$Time = "22:00",
    [switch]$Uninstall,
    [switch]$RunNow
)

$ErrorActionPreference = "Stop"
$ScriptDir = $PSScriptRoot
$SyncScript = Join-Path $ScriptDir "daily-sync.ps1"

if ($Uninstall) {
    if (Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue) {
        Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false
        Write-Output "Removed scheduled task '$TaskName'."
    }
    else {
        Write-Output "Scheduled task '$TaskName' does not exist."
    }
    exit 0
}

if (-not (Test-Path $SyncScript)) {
    throw "Cannot find sync script at: $SyncScript"
}

$Action = New-ScheduledTaskAction `
    -Execute "powershell.exe" `
    -Argument "-NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$SyncScript`""

$Trigger = New-ScheduledTaskTrigger -Daily -At $Time

$Settings = New-ScheduledTaskSettingsSet `
    -StartWhenAvailable `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries `
    -ExecutionTimeLimit (New-TimeSpan -Minutes 5)

$Principal = New-ScheduledTaskPrincipal `
    -UserId "$env:USERDOMAIN\$env:USERNAME" `
    -LogonType Interactive `
    -RunLevel Limited

Register-ScheduledTask `
    -TaskName $TaskName `
    -Action $Action `
    -Trigger $Trigger `
    -Settings $Settings `
    -Principal $Principal `
    -Description "Daily auto-commit, pull (--rebase), and push for tech-deep-dive-challenge skill." `
    -Force | Out-Null

Write-Output "Installed scheduled task '$TaskName' running daily at $Time."
Write-Output "Sync script: $SyncScript"

if ($RunNow) {
    Start-ScheduledTask -TaskName $TaskName
    Write-Output "Triggered '$TaskName' immediately."
}
