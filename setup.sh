#!/bin/bash
# Claude Code Thinking Toggle Fix
# Rebinds Ctrl+T to toggle thinking on/off (replaces broken Option+T on macOS)

set -e

KEYBINDINGS_FILE="$HOME/.claude/keybindings.json"

mkdir -p "$HOME/.claude"

if [ -f "$KEYBINDINGS_FILE" ]; then
  echo "Existing keybindings found at $KEYBINDINGS_FILE"
  echo "Backing up to ${KEYBINDINGS_FILE}.bak"
  cp "$KEYBINDINGS_FILE" "${KEYBINDINGS_FILE}.bak"
fi

cat > "$KEYBINDINGS_FILE" << 'EOF'
{
  "$schema": "https://www.schemastore.org/claude-code-keybindings.json",
  "$docs": "https://code.claude.com/docs/en/keybindings",
  "bindings": [
    {
      "context": "Global",
      "bindings": {
        "ctrl+t": "chat:thinkingToggle"
      }
    }
  ]
}
EOF

echo "Done! Ctrl+T is now bound to thinking toggle."
echo "Restart Claude Code for changes to take effect."
