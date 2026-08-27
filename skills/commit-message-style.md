# Commit Message Style Guide

Format commits using Conventional Commits:

```
<type>(<scope>): <short summary>

[optional body detailing rationale]
```

### Types
- `feat`: A new feature
- `fix`: A bug fix
- `docs`: Documentation changes
- `style`: Formatting or visual styling changes
- `refactor`: Code change that neither fixes a bug nor adds a feature
- `test`: Adding or updating tests
- `chore`: Maintenance tasks or build script updates
- `wip`: Draft, stub, or unverified change. Expected to be superseded by a `feat` / `fix` / `refactor` commit; searchable in history via `git log --grep=wip`. On failed iterations, do not amend or rebase — add an explicit `fix(...): revert ...` commit to preserve the attempt.
