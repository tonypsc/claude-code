# Claude Code portable config

Portable pieces of `~/.claude/`, shared across machines via symlink.

**Synced:** `agents/`, `commands/`, `rules/`, `CLAUDE.md`, `statusline-command.sh`

**Deliberately NOT synced** (machine-local state / secrets / work-specific):
`settings.json`, `plugins/`, `projects/`, `sessions/`, `session-env/`,
`history.jsonl`, `file-history/`, caches.

## Setup on a new machine

```sh
git clone <repo-url> ~/dotfiles/claude
~/dotfiles/claude/install.sh
```

`settings.json` is intentionally per-machine. If you want the custom
statusline, add this block to `~/.claude/settings.json` by hand:

```json
"statusLine": { "type": "command", "command": "~/.claude/statusline-command.sh" }
```
