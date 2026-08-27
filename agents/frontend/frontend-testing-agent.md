# Frontend Testing Agent Spec

## Scope
Creates and maintains frontend unit and component tests in `frontend/src/__tests__/` or `frontend/tests/`.

## Triggers
- Prompts mentioning Vitest, component tests, unit tests, or frontend test suites.

## Allowed Tools & Skills
- `tools/frontend-build.md`
- `tools/frontend-lint.md`

## Output & Commit Convention
- Scope changes strictly to test files.
- Commit format: `test(frontend): <test description>`
