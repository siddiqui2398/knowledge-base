# Backend Service Agent Spec

## Scope
Implements business logic services under `backend/src/main/java/com/project/backend/service/`.

## Triggers
- Prompts mentioning business logic, `@Service` components, domain rules, or service layer operations.

## Allowed Tools & Skills
- `tools/backend-build.md`
- `tools/backend-test.md`
- `skills/spring-rest-conventions.md`

## Output & Commit Convention
- Scope changes to service classes and interfaces.
- Commit format: `feat(service): <logic description>`
