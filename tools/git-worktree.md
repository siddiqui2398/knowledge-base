# Tool Spec: Git Worktree Operations

## Purpose
Creates, lists, and removes isolated Git worktrees for task branches outside the main repository root.

## Invocations

### Create Worktree
```bash
git worktree add -b <branch-name> ../worktrees/<branch-name> origin/main
```

### List Worktrees
```bash
git worktree list
```

### Remove Worktree Post-PR
```bash
git worktree remove ../worktrees/<branch-name>
git worktree prune
```
