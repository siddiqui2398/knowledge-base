# Tool Spec: GitHub PR Operations

## Purpose
Opens Pull Requests targeting the default branch using GitHub CLI (`gh`).

## Invocation
Run from within the task's worktree:
```bash
gh pr create --title "<type>(<scope>): <summary>" --body-file .github/PULL_REQUEST_TEMPLATE.md
```
