#!/bin/bash
# Install Claude Code status line configuration
set -e

CLAUDE_DIR="$HOME/.claude"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$CLAUDE_DIR"

# Copy the status line script
cp "$SCRIPT_DIR/statusline-command.sh" "$CLAUDE_DIR/statusline-command.sh"
chmod +x "$CLAUDE_DIR/statusline-command.sh"

SETTINGS_FILE="$CLAUDE_DIR/settings.json"
STATUS_LINE='{"type":"command","command":"bash ~/.claude/statusline-command.sh"}'

if [ -f "$SETTINGS_FILE" ]; then
  if command -v jq >/dev/null 2>&1; then
    tmp=$(mktemp)
    jq --argjson sl "$STATUS_LINE" '.statusLine = $sl' "$SETTINGS_FILE" > "$tmp" && mv "$tmp" "$SETTINGS_FILE"
    echo "Updated existing settings.json with statusLine config."
  else
    echo "WARNING: jq not found. Please manually add this to $SETTINGS_FILE:"
    echo "  \"statusLine\": $STATUS_LINE"
  fi
else
  cat > "$SETTINGS_FILE" <<EOF
{
  "statusLine": {
    "type": "command",
    "command": "bash ~/.claude/statusline-command.sh"
  }
}
EOF
  echo "Created settings.json with statusLine config."
fi

echo "Done! Status line will appear next time you start Claude Code."
