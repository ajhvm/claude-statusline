# Claude Code Status Line

Custom status line for Claude Code showing context window usage, 5-hour session rate limit, and 7-day rate limit with visual bar graphs.

```
Ctx ████░░░░░░ 42% | 5h ██░░░░░░ 25% (3h 12m) | 7d █░░░░░░░ 12% (4d 2h)
```

## Install

```bash
git clone https://github.com/ajhvm/claude-statusline.git
cd claude-statusline
bash install.sh
```

The installer copies `statusline-command.sh` to `~/.claude/` and adds the `statusLine` config to `~/.claude/settings.json` (creating or merging as needed).

## Requirements

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code)
- `jq` (for install script to merge into existing settings; the status line script also uses it at runtime)

## What it shows

| Section | Description |
|---------|-------------|
| **Ctx** | Context window usage (% of token limit consumed) |
| **5h** | 5-hour rolling session rate limit usage + time until reset |
| **7d** | 7-day rolling rate limit usage + time until reset |
