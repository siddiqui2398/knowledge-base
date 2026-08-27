# WORKFLOW.md

Overview of the automated agentic task-execution workflow.

## End-to-End Task Lifecycle

1. **Intake & Routing**
   - Incoming request is evaluated against `AGENTS.md`.
   - `orchestrator-agent.md` selects the appropriate agent spec(s), skill(s), and tool(s).

2. **Worktree Isolation**
   - `git-pr-agent.md` initializes an isolated Git worktree for the task branch under `../worktrees/<branch>/`.

3. **Scoped Execution**
   - The selected specialized agent executes the scoped code changes within the worktree.
   - Code conventions are strictly followed based on matching docs in `skills/`.

4. **Verification & Testing**
   - Relevant testing and linting tools specified in `tools/` validate the changes.

5. **Commit & PR Creation**
   - `skills/commit-message-style.md` governs the commit format.
   - `tools/github-pr.md` opens a GitHub Pull Request using `.github/PULL_REQUEST_TEMPLATE.md`.
   - The task worktree is cleaned up post-completion.
