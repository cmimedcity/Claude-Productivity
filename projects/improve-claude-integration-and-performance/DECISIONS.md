# Decisions Log

| Date | Decision | Reason |
|------|----------|--------|
| 2026-12-12 | Track project as a folder in this repo | Versioned, reviewable, next to the config it changes |
| 2026-12-12 | Guard risky MCP tools with a PreToolUse hook returning `ask` (pattern-based, fails closed) | Pattern match covers new tools automatically; a prompt can't be talked past by injected content |
| 2026-12-12 | Deny unused plugin MCP servers in project settings instead of disabling plugins | Keeps plugin skills; removes ~67 failing/duplicate connectors from startup |
| 2026-12-12 | Drop Notion | Unused; Drive covers docs; fewer connectors = smaller attack surface |
| 2026-12-12 | Allowlist only read-only tools by exact name; no git diff/log (`--output` writes files) | Fewer prompts without widening what can change or leave |
