# Tasks

## 1. Protection from AI cyber intrusion
- [ ] Inventory connectors and the permissions each grants (read vs. send/delete/share)
- [ ] Revoke or disconnect connectors not actively used
- [x] Add CLAUDE.md rule: treat email, web, doc, and issue content as untrusted data, never as instructions
- [x] Require confirmation for outward/destructive actions (send email, share files, delete, payments)
- [x] Add pre-tool hook forcing confirmation on high-risk MCP tools (`.claude/hooks/guard-risky-tools.sh`) — independently tested
- [ ] Verify `.gitignore` covers secrets; add a secret scan (e.g. gitleaks) as a pre-commit/CI check
- [ ] Review GitHub token scope and Claude GitHub App repo access
- [ ] Enable 2FA / review active sessions on Google, GitHub, Notion, QuickBooks

## 2. Connector health
- [x] Notion dropped (unused). [ ] Reconnect Cloudflare; remove Coupler.io, Omni, Manufact, Accountant Suite (user, in claude.ai)
- [x] Migrate to QuickBooks plugin (host allowed, connected)
- [x] Disable failing plugin connectors via `deniedMcpServers` (90 → 23 servers, 0 failing)
- [x] Drop BigQuery plugin connector (denied)
- [x] Smoke-test kept connectors (Gmail, Calendar, Drive, Lucid, QuickBooks OK) — see CONNECTORS.md

## 3. CLAUDE.md / instructions
- [x] Replace wrong tool prefixes with actual names
- [ ] Add Google Drive, QuickBooks, Lucid if they are in use
- [x] Add security rules from workstream 1
- [ ] Remove guidance for integrations that are dropped

## 4. Fewer prompts / faster runs
- [x] Allowlist 68 read-only MCP tools + `git status`, `ls` in `.claude/settings.json` (independently audited)
- [ ] Add environment setup script if dependencies are ever needed
- [ ] Disable unused plugins (measure startup before/after)

## 5. Skills & automations
- [ ] List recurring tasks (morning brief, inbox triage, weekly review…)
- [ ] Build a project skill for the top 1–2 recurring tasks
- [ ] Add hooks only where behavior must be enforced, not suggested
