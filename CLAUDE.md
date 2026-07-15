# Global Instructions

## Shell command preferences

- Prefer the Read/Glob/Grep tools over shell `find` for locating and reading files.
- When shell `find` is needed, do NOT use `-exec`/`-execdir`/`-delete`.
  Pipe to `xargs` instead: `find <path> -name '<pat>' | xargs <cmd>`.

You can create it quickly yourself with the ! prefix in your prompt to run a shell command in-session, for example:

! cat > ~/.claude/CLAUDE.md <<'EOF'

# Global Instructions

## Shell command preferences

- Prefer the Read/Glob/Grep tools over shell `find` for locating and reading files.
- When shell `find` is needed, do NOT use `-exec`/`-execdir`/`-delete`.
  Pipe to `xargs` instead: `find <path> -name '<pat>' | xargs <cmd>`.
  EOF
