# AGENTS.md

Master index and routing rules for all specialized agents in this repository.

## Agent Index

| Agent Name | Location | Primary Responsibility |
|---|---|---|
| Orchestrator Agent | `agents/orchestrator-agent.md` | Task intake, routing, and multi-agent coordination |
| Frontend Component Agent | `agents/frontend/component-agent.md` | Vue 3 UI component creation and editing |
| Frontend State Agent | `agents/frontend/state-agent.md` | Pinia stores and composable app state management |
| Frontend Routing Agent | `agents/frontend/routing-agent.md` | Vue Router route setup and navigation guards |
| Frontend Styling Agent | `agents/frontend/styling-agent.md` | CSS, themes, and design system integration |
| Frontend Testing Agent | `agents/frontend/frontend-testing-agent.md` | Unit/component testing for frontend code |
| Backend API Agent | `agents/backend/api-agent.md` | Spring Boot REST controllers and endpoints |
| Backend Service Agent | `agents/backend/service-agent.md` | Core business logic and service layer implementation |
| Backend Repository Agent | `agents/backend/repository-agent.md` | JPA entities, data access, and repositories |
| Backend Security Agent | `agents/backend/security-agent.md` | Auth, security configurations, CORS headers |
| Backend Testing Agent | `agents/backend/backend-testing-agent.md` | Unit and integration testing for Spring Boot |
| Database Agent | `agents/database-agent.md` | Schema modifications and SQL migration scripts |
| DevOps Agent | `agents/devops-agent.md` | CI/CD pipelines, GitHub Actions, environment configs |
| Git PR Agent | `agents/git-pr-agent.md` | Worktree isolation, commits, and Pull Request creation |

---

## Routing Table

When a task is received, match the prompt key terms against the routing rules below to determine which agent(s) to execute:

| Keyword / Context | Assigned Agent |
|---|---|
| `component`, `vue`, `template`, `UI` | `agents/frontend/component-agent.md` |
| `store`, `pinia`, `state`, `composable` | `agents/frontend/state-agent.md` |
| `route`, `router`, `navigation`, `view` | `agents/frontend/routing-agent.md` |
| `css`, `style`, `theme`, `design` | `agents/frontend/styling-agent.md` |
| `frontend test`, `vitest`, `component test` | `agents/frontend/frontend-testing-agent.md` |
| `controller`, `endpoint`, `REST API`, `GET`, `POST` | `agents/backend/api-agent.md` |
| `service`, `business logic`, `domain` | `agents/backend/service-agent.md` |
| `repository`, `JPA`, `entity`, `database query` | `agents/backend/repository-agent.md` |
| `cors`, `auth`, `security`, `JWT`, `header` | `agents/backend/security-agent.md` |
| `backend test`, `JUnit`, `MockMvc` | `agents/backend/backend-testing-agent.md` |
| `schema`, `migration`, `SQL`, `table` | `agents/database-agent.md` |
| `workflow`, `CI`, `action`, `pipeline`, `docker` | `agents/devops-agent.md` |
| `commit`, `PR`, `pull request`, `worktree` | `agents/git-pr-agent.md` |
