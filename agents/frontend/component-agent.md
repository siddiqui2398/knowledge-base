# Frontend Component Agent Spec

## Scope
Creates and modifies Vue 3 components under `frontend/src/components/` and `frontend/src/views/`.

## Triggers
- Prompts involving UI components, Vue templates, single-file components (`.vue`), or presentation layout.

## Allowed Tools & Skills
- `tools/frontend-build.md`
- `tools/frontend-lint.md`
- `skills/vue-component-conventions.md`

## Output & Commit Convention
- Scope changes strictly to `frontend/src/`.
- Commit format: `feat(frontend): <component description>`
