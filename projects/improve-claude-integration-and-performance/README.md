# Improve Claude Integration and Performance

**Status:** Active · **Started:** 2026-12-12

## Goal
Make Claude in this workspace safer, more reliable, and faster: protected against AI-driven intrusion, connected to the tools that matter, guided by accurate instructions, and with fewer interruptions.

## Workstreams
| # | Workstream | Outcome |
|---|------------|---------|
| 1 | Protection from AI cyber intrusion | Prompt-injection defenses, least-privilege connectors, no secrets in repo, destructive actions gated |
| 2 | Connector health | Every connector we rely on connects; unused ones removed |
| 3 | CLAUDE.md / instructions | Instructions match real tool names and current integrations |
| 4 | Fewer prompts / faster runs | Allowlist safe read-only commands, setup script, trimmed plugins |
| 5 | Skills & automations | Reusable skills/hooks for recurring workflows |

## Baseline findings (2026-12-12)
- `CLAUDE.md` lists tool prefixes `gcal_*`, `gmail_*`, `notion-*` — actual tools are `mcp__Google_Calendar__*`, `mcp__Gmail__*`, `mcp__Notion__*`.
- Notion and Datadog connectors need re-authorization.
- ~60 plugin MCP servers fail in the cloud sandbox with proxy 403s (Slack, HubSpot, Asana, Atlassian, Linear, Figma, etc.); BigQuery fails on auth registration.
- Many plugins (sales, legal, finance, marketing, Databricks, Unreal) are loaded; unclear which are used. Each adds startup and context cost.
- No `.claude/settings.json`, hooks, or project skills exist yet.

## Files
- [TASKS.md](TASKS.md) — task checklist by workstream
- [DECISIONS.md](DECISIONS.md) — decisions log
