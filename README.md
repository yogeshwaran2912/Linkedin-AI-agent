<div align="center">

```
 ██╗     ██╗███╗   ██╗██╗  ██╗███████╗██████╗ ██╗███╗   ██╗
 ██║     ██║████╗  ██║██║ ██╔╝██╔════╝██╔══██╗██║████╗  ██║
 ██║     ██║██╔██╗ ██║█████╔╝ █████╗  ██║  ██║██║██╔██╗ ██║
 ██║     ██║██║╚██╗██║██╔═██╗ ██╔══╝  ██║  ██║██║██║╚██╗██║
 ███████╗██║██║ ╚████║██║  ██╗███████╗██████╔╝██║██║ ╚████║
 ╚══════╝╚═╝╚═╝  ╚═══╝╚═╝  ╚═╝╚══════╝╚═════╝ ╚═╝╚═╝  ╚═══╝
        ░▒▓█  D A I L Y   C Y B E R   P O S T   B O T  █▓▒░
```

![status](https://img.shields.io/badge/STATUS-ONLINE-00ff41?style=for-the-badge&labelColor=0d0d0d)
![agent](https://img.shields.io/badge/AGENT-ANTIGRAVITY-00ff41?style=for-the-badge&labelColor=0d0d0d)
![schedule](https://img.shields.io/badge/CRON-06%3A00%20DAILY-00ff41?style=for-the-badge&labelColor=0d0d0d)
![runtime](https://img.shields.io/badge/RUNTIME-100%25%20LOCAL-00ff41?style=for-the-badge&labelColor=0d0d0d)
![os](https://img.shields.io/badge/OS-WINDOWS%2011-00ff41?style=for-the-badge&labelColor=0d0d0d)

**`> An autonomous AI agent that wakes up at 06:00, researches cybersecurity & AI intel,`**
**`> forges a matching image, and drops a fresh post on LinkedIn. Every. Single. Day.`**

</div>

---

```bash
root@linkedin-bot:~$ cat /etc/motd

  [+] Zero manual work        -> AI does research, writing, image, posting
  [+] Zero repeats            -> every topic, fact, story & image style is logged
  [+] Zero cloud              -> runs on YOUR machine, YOUR Chrome, YOUR login
  [+] 6 content modules       -> cyber/AI news, facts, tips & insights
  [+] Fail-safe               -> never types passwords, never double-posts
```

---

## `0x00` ▸ TABLE OF CONTENTS

```
 ├── 0x01  How it works
 ├── 0x02  File system map
 ├── 0x03  Requirements
 ├── 0x04  Installation  (step by step)
 ├── 0x05  Test run
 ├── 0x06  Activate the 06:00 daily schedule
 ├── 0x07  Content engine
 ├── 0x08  Logs & history
 ├── 0x09  Customization
 ├── 0x0A  Troubleshooting
 ├── 0x0B  Kill switch / uninstall
 └── 0x0C  Warnings & rules of engagement
```

---

## `0x01` ▸ HOW IT WORKS

```
 ┌──────────────────────┐
 │  06:00  WINDOWS TASK │  Task Scheduler fires
 │      SCHEDULER       │
 └──────────┬───────────┘
            │  run-daily-post.ps1
            ▼
 ┌──────────────────────┐
 │  ANTIGRAVITY AGENT   │  agy.exe --print  (local CLI)
 │      (agy CLI)       │  loads SKILL.md
 └──────────┬───────────┘
            ▼
 ┌──────────────────────┐      ┌─────────────────────┐
 │ [0] ALREADY POSTED?  │─yes─▶│  EXIT (no double)   │
 └──────────┬───────────┘      └─────────────────────┘
            │ no
            ▼
 ┌──────────────────────┐
 │ [1] PICK CATEGORY    │  rotation: cyber ⇄ AI
 │ [2] RESEARCH + VERIFY│  2+ trusted sources
 │ [3] NO-REPEAT SCAN   │  vs post-history.json
 │ [4] WRITE POST       │  hook · body · question · #tags
 │ [5] GENERATE IMAGE   │  → images/YYYY-MM-DD.png
 └──────────┬───────────┘
            ▼
 ┌──────────────────────┐
 │ [6] GOOGLE CHROME    │  linkedin.com/feed → Start a post
 │     → LINKEDIN       │  attach image → paste → POST
 └──────────┬───────────┘
            ▼
 ┌──────────────────────┐
 │ [7] VERIFY ON        │  /recent-activity/all/
 │     ACTIVITY PAGE    │
 └──────────┬───────────┘
            ▼
 ┌──────────────────────┐
 │ [8] LOG TO HISTORY   │  post-history.json  ✔
 └──────────────────────┘
```

---

## `0x02` ▸ FILE SYSTEM MAP

```
C:\Users\ELCOT\Desktop\linkedin-daily-post\
│
├── README.md              ◀── you are here
├── SKILL.md               ◀── the brain: instructions the AI follows
├── post-history.json      ◀── memory: every post ever made (no-repeat DB)
├── run-daily-post.ps1     ◀── launcher: starts Antigravity with the skill
├── setup-6am-task.ps1     ◀── installer: registers the 06:00 daily task
│
├── images\                ◀── generated images  (2026-12-12.png ...)
└── logs\                  ◀── one log per run   (2026-12-12.log ...)
```

---

## `0x03` ▸ REQUIREMENTS

| `#` | Requirement | Check |
|:---:|---|---|
| 1 | Windows 10 / 11 | `winver` |
| 2 | **Google Antigravity** installed + signed in | app opens normally |
| 3 | **Antigravity CLI** (`agy.exe`) | `C:\Users\ELCOT\.gemini\bin\agy.exe --help` |
| 4 | **Google Chrome** | installed |
| 5 | **LinkedIn logged in** inside Chrome | open `linkedin.com/feed` → you see your feed |
| 6 | PC **always ON** + Windows user **signed in** | sleep disabled (see below) |
| 7 | Internet connection | for research, image & posting |

---

## `0x04` ▸ INSTALLATION

> Open **PowerShell** and run each block. Lines starting with `#` are comments.

### `STEP 01` ─ Verify the Antigravity CLI

```powershell
# should print the help menu
& "C:\Users\ELCOT\.gemini\bin\agy.exe" --help

# if it asks you to log in:
& "C:\Users\ELCOT\.gemini\bin\agy.exe" login
```

### `STEP 02` ─ Log in to LinkedIn in Chrome

```text
1. Open Google Chrome
2. Go to  https://www.linkedin.com/feed/
3. Log in and tick "Remember me"
4. Leave it logged in forever (do NOT log out)
```

> ⚠ The bot **never** types your password. If LinkedIn shows a login page or a CAPTCHA, the bot stops and writes `failed-login` to the history.

### `STEP 03` ─ Place the folder

The folder must be at:

```
C:\Users\ELCOT\Desktop\linkedin-daily-post\
```

> Moving it? Update the paths inside `run-daily-post.ps1`, `setup-6am-task.ps1` and `SKILL.md`.

### `STEP 04` ─ Stop the PC from sleeping

```powershell
# never sleep on AC power, never turn off disk
powercfg /change standby-timeout-ac 0
powercfg /change hibernate-timeout-ac 0
```

> The screen may turn off — that is fine. The PC itself must stay awake and you must stay **signed in** (locking with `Win + L` is OK).

### `STEP 05` ─ Allow PowerShell scripts (one time)

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

---

## `0x05` ▸ TEST RUN

> ⚠ This publishes a **real** post on your LinkedIn.

```powershell
powershell -ExecutionPolicy Bypass -File "C:\Users\ELCOT\Desktop\linkedin-daily-post\run-daily-post.ps1"
```

Then check:

```text
[✓] images\<today>.png       → image exists
[✓] logs\<today>.log         → run finished without error
[✓] post-history.json        → new entry with "status": "posted"
[✓] https://www.linkedin.com/in/yogeshwaran-tl/recent-activity/all/
                             → the post is at the top
```

**Alternative — watch it live in the Antigravity app:** open Agent chat and paste:

```text
Read and follow every step of C:\Users\ELCOT\Desktop\linkedin-daily-post\SKILL.md.
Open Google Chrome and publish today's LinkedIn post with its generated image.
```

---

## `0x06` ▸ ACTIVATE THE 06:00 DAILY SCHEDULE

```powershell
powershell -ExecutionPolicy Bypass -File "C:\Users\ELCOT\Desktop\linkedin-daily-post\setup-6am-task.ps1"
```

Verify:

```powershell
Get-ScheduledTask -TaskName "LinkedIn Daily Post (Antigravity)" | Get-ScheduledTaskInfo
```

```text
NextRunTime  : <tomorrow> 6:00:00 AM      ◀── armed ✔
```

| Setting | Value | Why |
|---|---|---|
| Trigger | Daily 06:00 | morning post |
| Run as | your Windows user, interactive | Chrome opens with your LinkedIn login |
| Start when available | ON | missed run (PC busy/asleep) runs ASAP |
| Wake to run | ON | wakes the PC if sleeping |
| Time limit | 1 hour | kills a stuck run |

Run it right now from Task Scheduler (optional):

```powershell
Start-ScheduledTask -TaskName "LinkedIn Daily Post (Antigravity)"
```

---

## `0x07` ▸ CONTENT ENGINE

```
 ┌─────────────┬───────────────────────────────────────────────┐
 │ MODULE      │ PAYLOAD                                       │
 ├─────────────┼───────────────────────────────────────────────┤
 │ cyber-news  │ real security news, last 48h, 2+ sources      │
 │ ai-news     │ real AI news, last 48h, 2+ sources            │
 │ cyber-fact  │ verified security fact / statistic            │
 │ ai-fact     │ verified AI fact / statistic                  │
 │ cyber-tip   │ practical lesson: phishing, MFA, zero trust…  │
 │ ai-insight  │ explainer: LLMs, AI in security, ethics…      │
 └─────────────┴───────────────────────────────────────────────┘
```

**Anti-repeat protocol**

```text
 ✗ same news story / CVE / announcement      → rejected
 ✗ same fact or statistic                    → rejected
 ✗ same sub-topic within 60 days             → rejected
 ✗ same opening line as last 30 posts        → rejected
 ✗ same image style as last 3 posts          → rejected
 ✗ same category as yesterday                → rejected
```

**Post anatomy**

```text
 ┌──────────────────────────────────────────┐
 │ HOOK      1 punchy line                  │
 │ BODY      120–220 words, short paragraphs│
 │ TAKEAWAY  1 practical action             │
 │ QUESTION  invite comments                │
 │ SOURCE    https://...                    │
 │ #TAGS     3–5 hashtags                   │
 │ [IMAGE]   1200×1200, matches the topic   │
 └──────────────────────────────────────────┘
```

**Image styles (rotating):** `dark neon cyber` · `flat illustration` · `isometric 3D` · `blue hologram` · `minimal gradient` · `photo-style tech` · `blueprint line-art` · `glassmorphism`

---

## `0x08` ▸ LOGS & HISTORY

```powershell
# today's log
Get-Content "C:\Users\ELCOT\Desktop\linkedin-daily-post\logs\$(Get-Date -Format yyyy-MM-dd).log"

# full history
Get-Content "C:\Users\ELCOT\Desktop\linkedin-daily-post\post-history.json"
```

History entry format:

```json
{
  "date": "2026-12-13",
  "time": "06:04",
  "category": "cyber-news",
  "topic": "Short description of the exact topic",
  "keywords": ["ransomware", "healthcare"],
  "hook": "First line of the post",
  "source_url": "https://...",
  "image_file": "images/2026-12-13.png",
  "image_style": "isometric 3D",
  "post_url": "https://www.linkedin.com/feed/update/...",
  "status": "posted"
}
```

| status | meaning |
|---|---|
| `posted` | ✔ success |
| `failed-login` | LinkedIn wanted a login / CAPTCHA → log in manually once |
| `failed` | something broke → read the log |

> ⚠ Never delete `post-history.json` — it is the bot's memory. Without it, topics may repeat.

---

## `0x09` ▸ CUSTOMIZATION

| Want to change… | Edit |
|---|---|
| Post time | `setup-6am-task.ps1` → `-At 6:00AM` → re-run the script |
| Topics / categories | `SKILL.md` → **Step 1** |
| Trusted sources | `SKILL.md` → **Step 2** |
| Post length / tone / hashtags | `SKILL.md` → **Step 3** |
| Image styles / size | `SKILL.md` → **Step 4** |
| LinkedIn profile URL | `SKILL.md` → **Step 5** |
| Max run time | `run-daily-post.ps1` → `--print-timeout 45m` |

---

## `0x0A` ▸ TROUBLESHOOTING

```text
┌─[ERROR]─ Nothing happened at 06:00
│  → PC was off / asleep / user signed out
│  → Check:  Get-ScheduledTask -TaskName "LinkedIn Daily Post (Antigravity)" | Get-ScheduledTaskInfo
│            (LastTaskResult 0 = OK)
│
├─[ERROR]─ status = failed-login
│  → Open Chrome, log in to LinkedIn with "Remember me". Next run will work.
│
├─[ERROR]─ Too many Chrome windows / screens opening
│  → Stop the run (see 0x0B), close extra windows, then test once
│    inside the Antigravity app to watch what it does.
│  → Keep only ONE Chrome window open with LinkedIn before 06:00.
│
├─[ERROR]─ Posted twice
│  → Should not happen (Step 0 checks history). Make sure
│    post-history.json is valid JSON and was not deleted.
│
├─[ERROR]─ 'agy' not found / not logged in
│  → & "C:\Users\ELCOT\.gemini\bin\agy.exe" login
│
├─[ERROR]─ Script blocked by execution policy
│  → Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
│
└─[ERROR]─ Run stuck / takes forever
   → It is killed automatically after 1 hour. Read logs\<today>.log
```

---

## `0x0B` ▸ KILL SWITCH / UNINSTALL

```powershell
# ■ stop a run that is happening right now
Get-Process agy -ErrorAction SilentlyContinue | Stop-Process -Force

# ■ pause the daily schedule (keeps it installed)
Disable-ScheduledTask -TaskName "LinkedIn Daily Post (Antigravity)"

# ▶ resume it
Enable-ScheduledTask  -TaskName "LinkedIn Daily Post (Antigravity)"

# ✖ remove the schedule completely
Unregister-ScheduledTask -TaskName "LinkedIn Daily Post (Antigravity)" -Confirm:$false
```

> ⚠ `Stop-Process agy` also closes any Antigravity CLI session you have open yourself.

---

## `0x0C` ▸ WARNINGS & RULES OF ENGAGEMENT

```text
 [!] LinkedIn's User Agreement does not allow bots/automation on accounts.
     Daily automated posting can get the account restricted. Use at your own risk.
     The official LinkedIn Share API is the approved route for automation.

 [!] The run uses --dangerously-skip-permissions so it can work unattended.
     The agent can act on this PC without asking. Keep SKILL.md trusted.

 [!] AI can make mistakes. Read your posts now and then.
```

**The bot will NEVER:**

```text
 ✗ type or store your password          ✗ like / comment / message / connect
 ✗ invent facts, CVEs or statistics     ✗ share exploit code or attack steps
 ✗ name or shame private individuals    ✗ post political or promo content
 ✗ copy article text                    ✗ post twice on the same day
```

---

<div align="center">

```
 ┌──────────────────────────────────────────────────────────┐
 │  root@linkedin-bot:~$ ./run --daily --time 06:00         │
 │  [ OK ] agent armed. see you tomorrow morning.  _        │
 └──────────────────────────────────────────────────────────┘
```

![made-with](https://img.shields.io/badge/MADE%20WITH-ANTIGRAVITY%20AI-00ff41?style=flat-square&labelColor=0d0d0d)
![skill](https://img.shields.io/badge/SKILL-linkedin--daily--post-00ff41?style=flat-square&labelColor=0d0d0d)

</div>
