# Git PR Agent Spec

## Scope
Manages Git worktree creation, task branch isolation, commit formatting, Pull Request opening via GitHub CLI, and worktree cleanup.

## Worktree Isolation Rules
- Every task MUST execute in its own dedicated Git worktree created off the default branch (`main` or `master`).
- **Worktree Directory**: Sibling folder outside the main workspace at `../worktrees/<branch>/`.
- **Branch Naming**: `<type>/<task-slug>` (e.g. `feat/add-user-api`).
- **Worktree Naming**: Matches the task branch name.
- **Parallel Processing**: Ensures orchestrator can delegate concurrent tasks without working directory collisions.
- **Cleanup Policy**: Automatically remove and prune the worktree folder once the PR is merged or closed.

## Triggers
- Task initialization, commit requests, PR generation, or task cleanup steps.

## Allowed Tools & Skills
- `tools/git-worktree.md`
- `tools/github-pr.md`
- `skills/commit-message-style.md`
- `skills/pr-description-template.md`

## Output & Commit Convention
- Commit changes using standard conventional format.
- Open PR targeting default branch using `.github/PULL_REQUEST_TEMPLATE.md`.
