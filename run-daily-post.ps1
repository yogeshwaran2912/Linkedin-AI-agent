# Runs the LinkedIn daily post skill with the local Antigravity CLI (agy).
# Started every day at 6:00 AM by Windows Task Scheduler (see setup-6am-task.ps1).

$SkillDir = "C:\Users\ELCOT\Desktop\linkedin-daily-post"
$Agy      = "C:\Users\ELCOT\.gemini\bin\agy.exe"
$Today    = Get-Date -Format "yyyy-MM-dd"

New-Item -ItemType Directory -Force "$SkillDir\logs"   | Out-Null
New-Item -ItemType Directory -Force "$SkillDir\images" | Out-Null
$Log = "$SkillDir\logs\$Today.log"

Set-Location $SkillDir

$Prompt = "Today is $Today. Read and follow every step of the skill file $SkillDir\SKILL.md exactly. " +
          "Use $SkillDir\post-history.json for the no-repeat check and update it at the end. " +
          "Open Google Chrome and publish today's LinkedIn post with its generated image."

"=== Run started $(Get-Date) ===" | Out-File -Append -Encoding utf8 $Log

& $Agy --print $Prompt `
       --add-dir $SkillDir `
       --dangerously-skip-permissions `
       --print-timeout 45m 2>&1 | Out-File -Append -Encoding utf8 $Log

"=== Run finished $(Get-Date) (exit $LASTEXITCODE) ===" | Out-File -Append -Encoding utf8 $Log
