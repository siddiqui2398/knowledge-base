# SCAFFOLD.md

> Instructions for the IDE agent (Antigravity) to generate a **directory and file skeleton only**.
> Do **not** generate implementation code, dependencies, or business logic in this pass — only
> create folders, placeholder/config files, and the markdown docs listed below. Where a file
> "must exist to be valid" (e.g. `pom.xml`, `package.json`, a single Hello World component/API),
> keep it to the minimum required to prove the skeleton boots — nothing more.

---

## 1. Purpose

This is a greenfield project that automates a workflow using an agentic development flow.
Claude (via Antigravity) will read this file, generate the structure below, and going forward
will use `agents/`, `skills/`, `tools/`, and the root markdown files to decide which agent
handles an incoming task, then commit and open a PR on GitHub for the result.

---

## 2. Top-level directory structure

```
project-root/
├── frontend/                  # Vue.js app
├── backend/                   # Spring Boot app
├── database/                  # DB schema / sample data
├── agents/                    # Agent definitions (markdown, one file per agent)
├── skills/                    # Reusable skill definitions (markdown)
├── tools/                     # Tool definitions / wrappers agents can call
├── docs/                      # Architecture & workflow docs
├── .github/
│   ├── workflows/             # CI + PR automation
│   └── PULL_REQUEST_TEMPLATE.md
├── AGENTS.md                  # Index + routing rules for all agents
├── WORKFLOW.md                # How a task flows: intake -> agent -> commit -> PR
├── CONTRIBUTING.md
├── README.md
└── SCAFFOLD.md                # this file
```

---

## 3. `frontend/` — Vue.js

Generate a minimal Vue 3 (Vite) project with a single Hello World component only.

```
frontend/
├── src/
│   ├── components/
│   │   └── HelloWorld.vue     # single sample component, no extra features
│   ├── App.vue
│   └── main.js
├── public/
├── package.json
├── vite.config.js
└── .env.example                # placeholder for VITE_API_BASE_URL
```

Notes for the agent:
- Use Vite + Vue 3 `<script setup>` convention. Package manager is **npm**.
- `HelloWorld.vue` should render static "Hello World" text — no state, no API call yet.
- `.env.example` should reserve a variable pointing to the backend base URL so the CORS
  wiring in step 4 has somewhere to point.
- `package.json` should list the required dependencies (vue, vite, @vitejs/plugin-vue) with
  versions, but **do not run `npm install`** — no `node_modules/`, no lockfile generation.
  Dependency installation is a separate, later step the user will trigger manually.

---

## 4. `backend/` — Spring Boot

Generate a minimal Spring Boot project with one Hello World REST endpoint and CORS enabled
for the Vue dev server origin.

```
backend/
├── src/
│   ├── main/
│   │   ├── java/com/project/backend/
│   │   │   ├── BackendApplication.java
│   │   │   ├── controller/
│   │   │   │   └── HelloController.java     # GET /api/hello
│   │   │   └── config/
│   │   │       └── CorsConfig.java          # allows frontend origin (e.g. localhost:5173)
│   │   └── resources/
│   │       └── application.yml
│   └── test/
│       └── java/com/project/backend/
│           └── HelloControllerTest.java
├── pom.xml
```

Notes for the agent:
- `HelloController` exposes a single `GET /api/hello` returning a static JSON message.
- `CorsConfig` should allow the Vue dev server origin (default `http://localhost:5173`),
  configurable via `application.yml` so it isn't hardcoded.
- Keep dependencies to `spring-boot-starter-web` (+ test starter). No DB, no security starter
  in this skeleton pass.
- `pom.xml` should declare these dependencies with versions, but **do not run `mvn install` /
  `mvn package`** and do not trigger a dependency download. Building is a separate, later step
  the user will trigger manually.

---

## 5. `database/`

```
database/
├── schema.sql          # sample table(s) matching the Hello World scope only
├── seed-data.sql        # optional sample rows
└── README.md            # how to run the script locally
```

Notes for the agent: keep `schema.sql` to one illustrative table — this is a placeholder to
prove the folder and convention exist, not a real data model yet.

---

## 6. `agents/` — granular agent roster

Each agent is a single markdown file describing: **scope, inputs it expects, tools/skills it's
allowed to use, output format (code + commit message), and PR conventions**. Root-level
`AGENTS.md` indexes all of them and holds the routing table Claude uses to pick an agent for
an incoming task.

```
agents/
├── orchestrator-agent.md        # routes an incoming task to the right agent(s) below
├── frontend/
│   ├── component-agent.md       # builds/edits Vue components
│   ├── state-agent.md           # Pinia/composables, app state
│   ├── routing-agent.md         # vue-router configuration
│   ├── styling-agent.md         # CSS/design-system concerns
│   └── frontend-testing-agent.md
├── backend/
│   ├── api-agent.md             # REST controllers
│   ├── service-agent.md         # business logic layer
│   ├── repository-agent.md      # persistence/JPA layer
│   ├── security-agent.md        # auth, CORS, headers
│   └── backend-testing-agent.md
├── database-agent.md            # schema changes, migrations
├── devops-agent.md               # CI, GitHub Actions, environment config
└── git-pr-agent.md               # worktree-based commit + PR conventions (see skills/tools below)
```

Notes for the agent: `git-pr-agent.md` should specify that each task is done in its **own git
worktree** (one worktree per task/branch, created off the default branch), so the orchestrator
can hand parallel tasks to different agents without them clobbering each other's working
directory. The spec should describe: worktree naming convention, branch naming convention,
where worktrees live (e.g. a sibling `../worktrees/<branch>/` folder, kept out of the main
repo tree), and cleanup (removing the worktree once the PR is merged/closed).

Notes for the agent: each file is a short markdown spec, not code. Use a consistent template
across all agent files (Scope / Triggers / Allowed tools+skills / Output & commit convention).

---

## 7. `skills/`

Reusable, composable instructions any agent can reference (analogous to a "how-to" library).

```
skills/
├── vue-component-conventions.md
├── spring-rest-conventions.md
├── cors-configuration.md
├── sql-migration-conventions.md
├── commit-message-style.md
└── pr-description-template.md
```

---

## 8. `tools/`

Definitions/wrappers for anything an agent might invoke (build, lint, test, git operations).
Markdown spec files describing the tool's purpose and invocation; actual scripts come later.

```
tools/
├── frontend-build.md
├── frontend-lint.md
├── backend-build.md
├── backend-test.md
├── db-migrate.md
├── git-worktree.md        # create/list/remove worktrees per task branch
└── github-pr.md            # `gh pr create` conventions, run from within a task's worktree
```

---

## 9. `.github/`

```
.github/
├── workflows/
│   ├── frontend-ci.yml     # lint/build/test on frontend changes
│   ├── backend-ci.yml      # build/test on backend changes
│   └── pr-automation.yml   # optional: auto-label PRs by folder touched
└── PULL_REQUEST_TEMPLATE.md
```

---

## 10. Root markdown files

- **`AGENTS.md`** — index of every agent in `agents/`, plus the **routing table**: task
  keyword/pattern → agent(s) to invoke. This is what Claude reads first for any new task.
- **`WORKFLOW.md`** — describes the end-to-end loop: *task given → orchestrator-agent picks
  agent(s) → agent makes changes → git-pr-agent commits → PR opened on GitHub*.
- **`CONTRIBUTING.md`** — branch naming, commit message format, PR review expectations.
- **`README.md`** — project overview, how to run frontend/backend locally, links to `AGENTS.md`
  and `WORKFLOW.md`.

---

## 11. Task-routing / agentic workflow expectations (for Claude, not just Antigravity)

Once the skeleton above exists, ongoing behavior should be:

1. Read `AGENTS.md` routing table to identify the matching agent(s) for the task.
2. Load that agent's markdown spec from `agents/` plus any `skills/` and `tools/` it references.
3. Create a new **git worktree** for the task (per `tools/git-worktree.md` convention) and make
   the code change scoped to that agent's folder only, inside that worktree.
4. Follow `skills/commit-message-style.md` for the commit, made from within the worktree.
5. Open a PR from that branch using `skills/pr-description-template.md` / `tools/github-pr.md`
   conventions, then remove the worktree once the PR is opened (or once merged, per policy
   defined in `git-pr-agent.md`).

This section itself should not be turned into code in this pass — it's the operating
convention `AGENTS.md` and `WORKFLOW.md` will spell out in full once generated.

---

## 12. Explicit constraints for this generation pass

- Create folders and the minimum files needed for each project (frontend/backend) to be a
  valid, buildable skeleton — nothing beyond one Hello World component and one Hello World
  endpoint with CORS.
- Do not add authentication, database wiring beyond the sample SQL file, state management
  libraries, or extra pages/components.
- Every file under `agents/`, `skills/`, `tools/`, and the root `*.md` files should be created
  as markdown specs (content can be a short placeholder outline) — not executable code.
- No `.git` initialization, commits, or PRs should happen as part of this scaffold step itself.
- Do not run `npm install`, `mvn install`/`mvn package`, or any other dependency-download
  command during this scaffold pass — `package.json` and `pom.xml` should only declare
  dependencies, not fetch them.
- No git worktrees should be created during this scaffold step either — worktree creation is
  part of the later task-routing workflow (Section 11), not the initial skeleton generation.
