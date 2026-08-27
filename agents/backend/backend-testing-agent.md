# Backend Testing Agent Spec

## Scope
Creates and maintains Spring Boot backend unit and integration tests in `backend/src/test/java/`.

## Triggers
- Prompts mentioning JUnit 5, MockMvc, integration tests, or unit test coverage for backend.

## Allowed Tools & Skills
- `tools/backend-build.md`
- `tools/backend-test.md`

## Output & Commit Convention
- Scope changes strictly to test packages.
- Commit format: `test(backend): <test description>`
