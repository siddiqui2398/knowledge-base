# Backend Repository Agent Spec

## Scope
Manages JPA entities and repositories under `backend/src/main/java/com/project/backend/repository/` and `entity/`.

## Triggers
- Prompts mentioning database entities, Spring Data JPA repositories, or database queries.

## Allowed Tools & Skills
- `tools/backend-build.md`
- `tools/backend-test.md`
- `skills/sql-migration-conventions.md`

## Output & Commit Convention
- Scope changes to entity model and repository interfaces.
- Commit format: `feat(repo): <entity description>`
