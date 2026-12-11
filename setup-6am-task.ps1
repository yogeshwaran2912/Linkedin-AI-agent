# Registers a Windows Task Scheduler job that runs the LinkedIn post every day at 6:00 AM.
# Run once:  powershell -ExecutionPolicy Bypass -File "C:\Users\ELCOT\Desktop\linkedin-daily-post\setup-6am-task.ps1"
# Remove:    Unregister-ScheduledTask -TaskName "LinkedIn Daily Post (Antigravity)" -Confirm:$false

$Script = "C:\Users\ELCOT\Desktop\linkedin-daily-post\run-daily-post.ps1"

$Action   = New-ScheduledTaskAction -Execute "powershell.exe" `
            -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$Script`""
$Trigger  = New-ScheduledTaskTrigger -Daily -At 6:00AM
$Settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -WakeToRun `
            -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries `
            -ExecutionTimeLimit (New-TimeSpan -Hours 1)
# Runs as you, only while you are signed in to Windows, so Chrome opens on your desktop
# with your existing LinkedIn login.
$Principal = New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType Interactive

Register-ScheduledTask -TaskName "LinkedIn Daily Post (Antigravity)" `
    -Action $Action -Trigger $Trigger -Settings $Settings -Principal $Principal -Force

Write-Host "Scheduled: every day at 6:00 AM -> $Script"
