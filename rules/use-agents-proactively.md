# Use Specialized Agents Proactively

When a task matches the purpose of an available agent, proactively spawn that agent rather than doing the work manually.

Key mappings:
- "review code" / "review CR" → `code-reviewer` agent
- "security review" → `security-reviewer` agent
- Architecture/design questions → `architect` agent
- Build failures → `build-error-resolver` agent
- Performance issues → `performance-optimizer` agent

Do not wait for the user to explicitly request an agent — if the task fits, use it by default.
