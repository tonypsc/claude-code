#!/bin/sh
# Symlink portable Claude Code config from this repo into ~/.claude/.
# Idempotent and non-destructive: backs up any pre-existing real file/dir
# before replacing it with a symlink. Leaves settings.json and all
# machine-local state untouched.
set -e

REPO_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CLAUDE_DIR="$HOME/.claude"
mkdir -p "$CLAUDE_DIR"

for f in agents commands rules skills CLAUDE.md statusline-command.sh; do
  target="$REPO_DIR/$f"
  link="$CLAUDE_DIR/$f"
  # Not present in the repo -> skip (avoids a dangling symlink)
  if [ ! -e "$target" ]; then
    echo "skip  $f (not in repo)"
    continue
  fi
  # Already correct symlink -> skip
  if [ -L "$link" ] && [ "$(readlink "$link")" = "$target" ]; then
    echo "ok    $f"
    continue
  fi
  # Real file/dir in the way -> back it up
  if [ -e "$link" ] && [ ! -L "$link" ]; then
    mv "$link" "$link.backup.$$"
    echo "moved $f -> $f.backup.$$"
  fi
  ln -sfn "$target" "$link"
  echo "link  $f"
done
