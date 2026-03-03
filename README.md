# Claude Code Thinking Toggle Fix (macOS)

**Problem:** Claude Code's default thinking toggle (`Option+T` / `Alt+T`) doesn't work on macOS Terminal.app. It shows:

```
To enable alt+t, run /terminal-setup
```

Running `/terminal-setup` and restarting Terminal.app often doesn't fix it either, because macOS Terminal sends Unicode characters (like `†`) instead of the expected meta key escape sequence when pressing `Option+T`.

## The Fix

Rebind the thinking toggle to `Ctrl+T` in Claude Code's keybindings file. This bypasses the broken `Option`/`Meta` key handling entirely.

### Quick Setup

```bash
# Create the keybindings file (or replace existing)
cat > ~/.claude/keybindings.json << 'EOF'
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
```

Then restart Claude Code. Press `Ctrl+T` to toggle thinking on/off.

### What This Does

- Replaces the default `Ctrl+T` action (toggle todos panel) with thinking toggle
- Works in **Global** context so it's available everywhere, not just when the chat input is focused
- The status bar will update to show `thinking: On` / `thinking: Off` when you press it

### Important Notes

**Use Global context, not Chat context.** Putting the binding in `Chat` context doesn't reliably work because `Ctrl+T` is already bound to `app:toggleTodos` in the `Global` context, which takes precedence. Binding in `Global` directly replaces it.

**Don't set `alwaysThinkingEnabled` in settings.json.** If you want thinking on-demand (toggle on when needed, toggle off when done), don't add `"alwaysThinkingEnabled": true` to `~/.claude/settings.json`. Just use the `Ctrl+T` toggle.

**No `/terminal-setup` needed.** This fix doesn't require configuring "Use Option as Meta key" in Terminal.app preferences.

### Merging with Existing Keybindings

If you already have a `~/.claude/keybindings.json`, add the Global binding to your existing `bindings` array:

```json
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
```

### What You Lose

`Ctrl+T` will no longer open the todos panel. If you still want the todos panel, bind it to a different key:

```json
{
  "context": "Global",
  "bindings": {
    "ctrl+t": "chat:thinkingToggle",
    "ctrl+shift+t": "app:toggleTodos"
  }
}
```

### Verification

After restarting Claude Code:
1. Check the status bar — it should show `thinking: Off`
2. Press `Ctrl+T` — status bar should change to `thinking: On`
3. Press `Ctrl+T` again — back to `thinking: Off`

### Why This Happens

On macOS, `Option+T` produces the character `†` (dagger) in most terminals. Claude Code expects the terminal to send an escape sequence (`ESC t`) when `Option` is pressed as a Meta key. Even with Terminal.app's "Use Option as Meta key" setting enabled, this doesn't always work reliably. Rebinding to `Ctrl+T` sidesteps the issue entirely since `Ctrl` key combinations are handled consistently across all terminals.

## Compatibility

- macOS Terminal.app
- iTerm2 (if Option-as-Meta isn't configured)
- Any terminal where `Option+T` / `Alt+T` doesn't work
- Claude Code (any version with keybindings support)

## License

MIT
