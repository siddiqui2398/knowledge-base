# DevOps Agent Spec

## Scope
Manages CI/CD workflow definitions, GitHub Actions automation, and deployment configs under `.github/`.

## Triggers
- Prompts mentioning GitHub Actions, CI/CD pipelines, build automation, or Docker.

## Allowed Tools & Skills
- `skills/commit-message-style.md`

## Output & Commit Convention
- Scope changes strictly to workflow definitions and configuration files.
- Commit format: `ci: <devops description>`
