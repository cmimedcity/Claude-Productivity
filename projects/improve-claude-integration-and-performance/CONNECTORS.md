# Connector Health — 2026-12-12

Each connected connector was tested with one read-only call from a cloud session.

## claude.ai connectors
| Connector | State | Smoke test | Action |
|---|---|---|---|
| Gmail | connected | ✅ list_labels | — |
| Google Calendar | connected | ✅ list_calendars | — |
| Google Drive | connected | ✅ list_recent_files | — |
| Lucid | connected | ✅ search | — |
| Intuit QuickBooks | connected | ✅ company_info | **Connector retires Jan 2027**: move to the new Intuit QuickBooks connector |
| Notion | needs_reconnect | ❌ | Reconnect in claude.ai → Settings → Connectors |
| Cloudflare Developer Platform | needs_reconnect | ❌ | Reconnect or remove if unused |
| Intuit Accountant Suite | connect_incomplete | ❌ | Finish setup or remove |
| Manufact | connect_incomplete | ❌ | Finish setup or remove |
| Coupler.io | not_connected | ❌ | Connect or remove |
| Omni Analytics | not_connected | ❌ | Connect or remove |

## Plugin MCP servers (from installed plugins)
About 60 fail in cloud sessions. The causes:
- **Proxy 403**: the cloud environment's network policy is "Limited" with no extra hosts allowed. This blocks Slack, HubSpot, Asana, Atlassian, Linear, Figma, Canva, Notion (plugin copy), Box, Egnyte, ClickUp, monday.com, Calendly, Gong, PagerDuty, Intercom, Ahrefs, Amplitude and others.
- **Auth**: Datadog needs sign-in. BigQuery's auth server doesn't support dynamic client registration.
- **iMessage**: local-only (macOS). It can't work in a cloud session.

Several plugins duplicate the connectors above, for example the Gmail and Google Calendar servers that ship inside the design, engineering, finance and legal plugins. They add startup cost and add no capability.

## Fix applied (2026-12-12)
`.claude/settings.json` now has a `deniedMcpServers` list with 67 entries: 63 by URL, plus 4 by name for the BigQuery and Google duplicates. It covers every plugin MCP server that failed, needed auth, or duplicated a claude.ai connector. The plugins' **skills are kept**; only their connectors are off.
- Checked with `claude mcp list`: 90 plugin servers before, 23 after, with **0 failing** after. The 23 left are inert "not configured" stubs, pdf-viewer, and iMessage (local Mac only).
- The Google duplicates (Gmail, Calendar, Drive, BigQuery) are denied by plugin name, not URL, so the claude.ai Gmail, Calendar and Drive connectors can't be matched by mistake.
- To bring one back, delete its entry from `deniedMcpServers` and allow its host in the cloud environment's network settings.

## Still on you
- Reconnect **Notion** and **Cloudflare** in claude.ai → Settings → Connectors.
- Remove **Coupler.io, Omni Analytics, Manufact, Intuit Accountant Suite** in the same place. They're unused.
- **QuickBooks connector retires Jan 2027.** Before then, switch to the new Intuit QuickBooks connector or plugin.

## Update: plugin cleanup and reconnect (2026-12-12, later)
- The user removed these plugins on claude.ai: sales, legal, finance, design, engineering, product-management, operations, monday-com, monday-crm, databricks, imessage, claude-code-setup.
- Still installed: QuickBooks, small-business, marketing, productivity, pdf-viewer, golf-sponsor-report-update, skill-creator, superpowers, unreal-engine, cowork-plugin-management.
- Removing the plugins also dropped the Gmail, Calendar and Drive connectors. The user reconnected them from the phone, because the QR passkey prompt on desktop never confirmed. Read-only checks pass for all three.
- The deny list was rebuilt for the plugins that remain: 46 entries, 52 → 6 plugin servers, 0 failing.
- **QuickBooks now goes through the QuickBooks plugin.** The old connector disconnected and was retiring anyway. `mcp.quickbooks.intuit.com` was added to the cloud environment's allowed hosts, and the plugin shows as Connected.
