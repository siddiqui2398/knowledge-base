# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A greenfield full-stack skeleton driven by an **agentic workflow**. The repository is organized as two applications plus a layer of markdown-driven orchestration:

- `frontend/` — Vue 3 + Vite SPA (port `5173`)
- `backend/` — Spring Boot 3.2.3 REST API (port `8080`), Java 17, Maven
- `database/` — SQL schema/seed placeholders
- `agents/` — Declarative agent specs (markdown) routing tasks to specialized agents
- `skills/` — Reusable conventions (commit style, CORS, Vue/Spring/SQL patterns)
- `tools/` — Tool invocations (build, test, lint, worktree, PR)
- `.github/` — CI workflows and PR template

The current state is the **scaffold/Hello-World pass**: `frontend/src/components/HelloWorld.vue`, `backend/.../controller/HelloController.java` (GET `/api/hello`), and CORS allowed via `application.yml`. No DB wiring, security, or state management is wired yet.

## Agentic Workflow (How Tasks Move Through the Repo)

The driving documents for any task are `AGENTS.md` (routing table), `WORKFLOW.md` (lifecycle), and `CONTRIBUTING.md` (branch/PR conventions). The end-to-end loop:

1. **Intake/routing** — `agents/orchestrator-agent.md` reads `AGENTS.md`'s routing table and picks the specialized agent(s) for the request.
2. **Worktree isolation** — `agents/git-pr-agent.md` (via `tools/git-worktree.md`) creates an isolated worktree at `../worktrees/<branch>/` off `main` so parallel agents don't collide.
3. **Scoped execution** — The chosen agent edits only its domain folder inside the worktree, following conventions in `skills/` (e.g. `vue-component-conventions.md`, `spring-rest-conventions.md`, `cors-configuration.md`).
4. **Verify** — Tools in `tools/` (`frontend-build.md`, `backend-test.md`, `frontend-lint.md`) validate.
5. **Commit + PR** — Commit per `skills/commit-message-style.md` (Conventional Commits), open PR via `tools/github-pr.md` using `.github/PULL_REQUEST_TEMPLATE.md`, then remove and prune the worktree.

Branch naming (per `CONTRIBUTING.md`): `feat/<slug>`, `fix/<slug>`, `chore/agent-<name>`.

## Common Commands

### Frontend (Vue 3 + Vite)
```bash
cd frontend
npm install                # one-time
npm run dev                # dev server on http://localhost:5173
npm run build              # production build → frontend/dist/
npm run preview            # preview built bundle
```
Lint command is specified in `tools/frontend-lint.md` (no script wired in `package.json` yet — add one when introducing a linter).

### Backend (Spring Boot + Maven)
```bash
cd backend
mvn spring-boot:run       # dev run on http://localhost:8080
mvn test                  # run unit/integration tests
mvn clean package -DskipTests   # build executable JAR
```

### Database
Per `database/README.md`; sample scripts in `database/schema.sql` and `database/seed-data.sql`. Tool spec in `tools/db-migrate.md`.

### Worktree + PR
```bash
git worktree add -b feat/<slug> ../worktrees/feat-<slug> origin/main
# work inside ../worktrees/feat-<slug>/
git worktree remove ../worktrees/feat-<slug>
git worktree prune
gh pr create --base main
```

## CORS / Frontend-Backend Wiring

- Frontend dev origin: `http://localhost:5173` (set in `frontend/vite.config.js`).
- Backend base URL placeholder: `frontend/.env.example` → `VITE_API_BASE_URL=http://localhost:8080`.
- CORS is configured in `backend/src/main/resources/application.yml` under `cors.allowed-origins` (see `skills/cors-configuration.md`) — do **not** hardcode origins in Java sources. `CorsConfig.java` reads from YAML.

## Commit Style

Conventional Commits, enforced via `skills/commit-message-style.md`:
```
feat(frontend): add user profile component
fix(backend): handle null pointer in hello endpoint
docs(agents): update routing table
```
Scopes typically map to the domain folder being touched (`frontend`, `backend`, `database`, `agents`, `skills`, `tools`, `ci`).

## Default Behavior: Per-Iteration Commits

While working in a task's worktree, commit each logically-scoped change incrementally using Conventional Commits per `skills/commit-message-style.md`. Push in batches (when a logical phase completes, every ~3 commits, or at session boundaries) — not after every commit. Use `wip(<scope>):` prefix for unverified or incomplete iterations. For failed iterations, add an explicit revert commit (`fix(<scope>): revert ...`) rather than amending or rebasing. When the task is complete, run verification (`mvn test`, `npm run build`), then `gh pr create` per `tools/github-pr.md` and clean up the worktree. Doc-only tasks get a single commit at the end, not per-step.

## Architecture Notes for Future Sessions

- **Routing table in `AGENTS.md` is authoritative** for which agent owns a given task. If you add a new domain, add both an agent file under `agents/` and a row in the routing table.
- **Every file under `agents/`, `skills/`, `tools/` is a markdown spec**, not executable code. Skills reference conventions; tools reference shell commands. Real scripts land later as part of feature work.
- **Worktrees live outside the repo** at `../worktrees/<branch>/`. Do not create them inside the main checkout, and do not commit from the main checkout for feature work — always go through the worktree flow.
- **Skeleton scope is intentionally minimal**: a single Hello World on each side. When extending, respect the layering — frontend concerns stay in `frontend/`, backend business logic in service classes (`agents/backend/service-agent.md`), persistence in repositories (`agents/backend/repository-agent.md`), schema changes in `database/` driven by `database-agent.md`.
- **CI workflows** under `.github/workflows/` (frontend-ci, backend-ci, pr-automation) gate merges per `CONTRIBUTING.md`.
