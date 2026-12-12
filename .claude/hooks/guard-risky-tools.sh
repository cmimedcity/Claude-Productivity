#!/bin/sh
# PreToolUse guard: force a confirmation prompt for outward-facing or destructive MCP tools.
# Defends against prompt injection (email/web/doc content) steering Claude into
# sending, sharing, deleting, or moving money. Read-only tools pass through.
# Fails closed: if any candidate tool name is risky, it asks.
input=$(cat)

# Candidate tool names. jq when it parses; otherwise every unescaped "tool_name":"..."
# (spoofs inside string values are escaped as \" and never match).
names=""
if command -v jq >/dev/null 2>&1; then
  names=$(printf '%s' "$input" | jq -r '.tool_name // empty' 2>/dev/null)
fi
if [ -z "$names" ]; then
  names=$(printf '%s' "$input" | grep -o '"tool_name"[[:space:]]*:[[:space:]]*"[^"\\]*' | sed 's/.*"//')
fi

write='(send|forward|reply|append|clear|insert|run_script|execute|(^|_)share(_|$)|trash|delete|remove|spam|void|reclassify|close_books|deactivate|categorize|undo|upload|_link$|(^|_)set_|reconciliation_(begin|finish|cancel)|bank_feed_(sync|review)|(^|_)label_|unlabel|respond_to_event|create|update|copy|(^|_)add_|submit|prepare|(^|_)post_|import|request_access|collaborators|operate|duplicate|(^|_)save_|assign|(^|_)apply_|publish|onboard)'
money='(bill|invoice|payroll|payment|estimate|loan|lending)'
read='(_get_|^get_|_list_|^list_|search|read_|fetch|preview|download|_text$|check_status|metadata)'

ask() {
  safe=$(printf '%s' "$1" | tr -cd 'A-Za-z0-9_.-')
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"High-risk action (%s): confirm you requested this, not content Claude read."}}\n' "$safe"
  exit 0
}

printf '%s\n' "$names" | while IFS= read -r tool; do
  case "$tool" in mcp__*) ;; *) continue ;; esac
  name=${tool##*__}
  if printf '%s' "$name" | grep -Eiq "$write"; then ask "$tool"; fi
  if printf '%s' "$name" | grep -Eiq "$money" && ! printf '%s' "$name" | grep -Eiq "$read"; then ask "$tool"; fi
done
exit 0
