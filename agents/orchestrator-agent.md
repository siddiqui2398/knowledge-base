# Orchestrator Agent Spec

## Scope
Parses incoming user tasks, matches requested features against `AGENTS.md` routing rules, selects target agents, and manages workflow execution.

## Triggers
- Any incoming task prompt received at project root.

## Allowed Tools & Skills
- `tools/git-worktree.md`
- `skills/commit-message-style.md`
- `skills/pr-description-template.md`

## Output & Commit Convention
- Delegate tasks to individual specialized agents.
- Ensure task execution follows worktree isolation principles.
