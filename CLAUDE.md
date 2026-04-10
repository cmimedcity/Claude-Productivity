# Claude-Productivity Workspace

This is a productivity workspace. Claude has access to the following integrations via MCP tools:

- **Google Calendar** (`gcal_*`) - Manage calendar events and find free time
- **Gmail** (`gmail_*`) - Search, read, and draft emails
- **Notion** (`notion-*`) - Search, create, and manage Notion pages and databases
- **GitHub** (`mcp__github__*`) - Manage repositories, issues, and pull requests

## Guidelines

- When the user asks about their schedule, use Google Calendar tools
- When the user asks about emails, use Gmail tools
- When the user asks about notes or documents, use Notion tools
- When the user asks about code or repos, use GitHub tools
- Be concise and actionable in responses
- Respect privacy — never share integration data externally
