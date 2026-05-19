# Claude Code Status Line

Custom status line for Claude Code showing context window usage, 5-hour session rate limit, and 7-day rate limit with visual bar graphs.

```
Ctx ████░░░░░░ 42% | 5h ██░░░░░░ 25% (3h 12m) | 7d █░░░░░░░ 12% (4d 2h)
```

## Install

**macOS / Linux**
```bash
git clone https://github.com/ajhvm/claude-statusline.git
cd claude-statusline
bash install.sh
```

**Windows (PowerShell)**
```powershell
git clone https://github.com/ajhvm/claude-statusline.git
cd claude-statusline
.\install.ps1
```

The installer copies the status line script to `~/.claude/` and adds the `statusLine` config to `~/.claude/settings.json` (creating or merging as needed).

## Requirements

**macOS / Linux:** `jq`

**Windows:** PowerShell 5.1+ (built into Windows 10/11 — no extra dependencies)

## What it shows

| Section | Description |
|---------|-------------|
| **Ctx** | Context window usage (% of token limit consumed) |
| **5h** | 5-hour rolling session rate limit usage + time until reset |
| **7d** | 7-day rolling rate limit usage + time until reset |
