# Backend API Agent Spec

## Scope
Implements REST controllers and request mappings under `backend/src/main/java/com/project/backend/controller/`.

## Triggers
- Prompts mentioning REST controllers, endpoints, request mappings, or API design.

## Allowed Tools & Skills
- `tools/backend-build.md`
- `tools/backend-test.md`
- `skills/spring-rest-conventions.md`

## Output & Commit Convention
- Scope changes to Spring `@RestController` classes.
- Commit format: `feat(api): <endpoint description>`
