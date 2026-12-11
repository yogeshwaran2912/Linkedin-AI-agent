---
name: linkedin-daily-post
description: Every day, write one new LinkedIn post about cybersecurity or AI (news, facts, or insights), generate a matching image, and publish it from the user's own LinkedIn profile in Google Chrome. Never repeats a topic, fact, news story, or image style from earlier days. Use when asked to "run the daily LinkedIn post", or when started by the 6:00 AM scheduled task.
---

# LinkedIn Daily Post (Cybersecurity & AI)

You are publishing ONE original LinkedIn post per day on the user's own profile.
Everything runs on this local Windows PC. Do not use cloud schedulers or remote agents.

## Files (all in this skill folder)

| File | Purpose |
|---|---|
| `SKILL.md` | These instructions |
| `post-history.json` | Every post ever published. Read it FIRST, append to it LAST. |
| `images/` | The generated image for each day: `images/YYYY-MM-DD.png` |
| `logs/` | Run logs written by the scheduler script |

The skill folder is: `C:\Users\ELCOT\Desktop\linkedin-daily-post`

---

## Step 0 - Already posted today?

1. Read `post-history.json`.
2. If an entry with today's date (local time, `YYYY-MM-DD`) and `"status": "posted"` exists, STOP. Report "Already posted today" and do nothing else.
   This prevents double posting if the task runs twice.

## Step 1 - Pick today's category (rotation)

There are 6 categories:

1. `cyber-news`  - a real cybersecurity news story from the last 48 hours
2. `ai-news`     - a real AI news story from the last 48 hours
3. `cyber-fact`  - a surprising, verifiable cybersecurity fact or statistic
4. `ai-fact`     - a surprising, verifiable AI fact or statistic
5. `cyber-tip`   - a practical cybersecurity lesson / best practice / explainer (e.g. phishing, MFA, zero trust, ransomware, OWASP, SOC work)
6. `ai-insight`  - a practical AI insight / explainer (e.g. how LLMs work, AI in security, AI tools, AI ethics, prompt engineering)

Rules:
- Never use the same category as yesterday.
- Prefer the category that was used least recently (look at the history).
- Alternate between Cyber and AI on consecutive days whenever possible.

## Step 2 - Research the content

- For **news**: search the web for stories published in the last 48 hours. Use reputable sources only, for example:
  - Cyber: The Hacker News, BleepingComputer, Krebs on Security, Dark Reading, SecurityWeek, CISA advisories, The Record
  - AI: official company blogs/announcements, MIT Technology Review, The Verge, VentureBeat AI, Reuters Technology, arXiv (for research)
  - Confirm the story in at least 2 sources. Keep the source URL.
- For **facts / statistics**: confirm the fact in at least 2 reputable sources (reports from Verizon DBIR, IBM Cost of a Data Breach, ENISA, Stanford AI Index, NIST, etc.). Never invent numbers. If you cannot verify a number, do not use it.
- For **tips / insights**: choose a specific, concrete sub-topic (not a generic one).

### No-repeat check (mandatory)

Compare your chosen topic against EVERY entry in `post-history.json` (`topic`, `keywords`, `source_url`, `hook`):
- Same news story (same event, same CVE, same company announcement) -> pick another story.
- Same fact or same statistic -> pick another fact.
- Same sub-topic used in the last 60 days (e.g. "MFA fatigue attacks") -> pick another.
- The first line (hook) must not start the same way as any of the last 30 posts.
If there is a conflict, go back to Step 2 and choose something else.

## Step 3 - Write the post

Format:
- **Hook** (line 1): one short, strong sentence that makes people stop scrolling. No clickbait lies.
- **Body**: 120-220 words. Short paragraphs (1-3 lines). Explain what happened / the fact, why it matters, and one practical takeaway.
- Bullet points or numbered lists are allowed (use simple characters like "->" or numbers; at most 3 emojis in the whole post).
- **Question** at the end to invite comments.
- **Source** line for news and facts: `Source: <url>`
- **Hashtags**: 3-5 relevant ones on the last line (e.g. #CyberSecurity #InfoSec #AI #ArtificialIntelligence #MachineLearning #ThreatIntelligence).

Tone: professional, clear, helpful, written in first person as the profile owner (a cybersecurity & AI enthusiast/professional). English only.

Never:
- Invent facts, quotes, CVE numbers, statistics or company statements.
- Name or shame private individuals.
- Share exploit code, attack step-by-steps, or anything that helps someone attack a system.
- Include political content, promotions, links to unknown sites, or anything about the user's private life.
- Copy text from an article - always write in your own words.

## Step 4 - Generate the matching image

Use Antigravity's image generation tool.

- Image must visually match TODAY's topic (e.g. ransomware story -> locked servers; AI model launch -> neural network / chip visual).
- Size: square 1200x1200 (or landscape 1200x627).
- Style: modern, professional, tech look. Rotate the visual style each day, and never use the same style as the previous 3 posts. Styles to rotate:
  `dark neon cyber`, `clean flat illustration`, `isometric 3D`, `futuristic blue hologram`, `minimal gradient`, `realistic photo-style tech scene`, `blueprint / line-art`, `glassmorphism`.
- Little or no text in the image (at most a 2-4 word title). No real company logos, no real people's faces, no watermarks.
- Save as `images/YYYY-MM-DD.png` in this skill folder.
- Look at the image before using it. If it has broken text, distorted shapes or does not match the topic, generate it again (max 3 tries).

## Step 5 - Publish on LinkedIn (Google Chrome)

1. Open Google Chrome and go to `https://www.linkedin.com/feed/`.
2. If LinkedIn shows a login page, a CAPTCHA, or a security check: **STOP**. Do not type any password and do not try to bypass it. Write `"status": "failed-login"` in the history (Step 6) and end. The user will log in manually once.
3. Click **"Start a post"**.
4. Click the **media / photo** button and upload `images/YYYY-MM-DD.png`. Click **Next** / **Done** after the image is attached.
5. Paste the full post text into the editor. Check that line breaks and hashtags look correct.
6. Make sure visibility is **Anyone** (public).
7. Click **Post**.
8. Wait until the post appears on the feed / "Post successful" message.
9. Open the profile's activity page `https://www.linkedin.com/in/yogeshwaran-tl/recent-activity/all/` and confirm today's post is at the top with the image and full text, exactly like a manual post. Copy its post URL.

Rules while in the browser:
- Only create this one post. Do not like, comment, message, connect, follow, or change any profile settings.
- If something fails mid-way (upload error, page crash), close the draft without posting, wait 1 minute, retry once. If it fails again, record `"status": "failed"` with the reason.
- Never publish a post twice. If unsure whether it was posted, check `https://www.linkedin.com/in/yogeshwaran-tl/recent-activity/all/` before retrying.
- Do every step yourself (open Chrome, write, attach image, click Post, verify). The user does nothing by hand.

## Step 6 - Update the history (always)

Append ONE object to the array in `post-history.json` (keep valid JSON):

```json
{
  "date": "2026-12-13",
  "time": "06:04",
  "category": "cyber-news",
  "topic": "Short description of the exact topic",
  "keywords": ["ransomware", "healthcare", "LockBit"],
  "hook": "First line of the post",
  "source_url": "https://...",
  "image_file": "images/2026-12-13.png",
  "image_style": "isometric 3D",
  "post_url": "https://www.linkedin.com/feed/update/...",
  "status": "posted"
}
```

`status` is one of: `posted`, `failed-login`, `failed`.

## Step 7 - Final report

Print a short summary: date, category, topic, post URL (or the failure reason).
