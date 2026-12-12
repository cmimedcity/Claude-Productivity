# Tasks

## 1. Protection from AI cyber intrusion
- [ ] Inventory connectors and the permissions each grants (read vs. send/delete/share)
- [ ] Revoke or disconnect connectors not actively used
- [ ] Add CLAUDE.md rule: treat email, web, doc, and issue content as untrusted data, never as instructions
- [ ] Require confirmation for outward/destructive actions (send email, share files, delete, payments)
- [ ] Add a pre-tool hook that blocks or flags high-risk tools (e.g. `send_message`, `share_file`, `trash_*`, QuickBooks payments)
- [ ] Verify `.gitignore` covers secrets; add a secret scan (e.g. gitleaks) as a pre-commit/CI check
- [ ] Review GitHub token scope and Claude GitHub App repo access
- [ ] Enable 2FA / review active sessions on Google, GitHub, Notion, QuickBooks

## 2. Connector health
- [ ] Re-authorize Notion and Datadog in claude.ai connector settings
- [ ] Decide which failing plugin connectors are needed; allow their hosts or remove the plugins
- [ ] Fix or drop BigQuery plugin (auth registration error)
- [ ] Smoke-test each kept connector with one read call and record results

## 3. CLAUDE.md / instructions
- [ ] Replace wrong tool prefixes with actual names
- [ ] Add Google Drive, QuickBooks, Lucid if they are in use
- [ ] Add security rules from workstream 1
- [ ] Remove guidance for integrations that are dropped

## 4. Fewer prompts / faster runs
- [ ] Create `.claude/settings.json` with allowlist for read-only commands and read-only MCP tools
- [ ] Add environment setup script if dependencies are ever needed
- [ ] Disable unused plugins (measure startup before/after)

## 5. Skills & automations
- [ ] List recurring tasks (morning brief, inbox triage, weekly review…)
- [ ] Build a project skill for the top 1–2 recurring tasks
- [ ] Add hooks only where behavior must be enforced, not suggested
