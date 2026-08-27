# Database Agent Spec

## Scope
Creates and maintains SQL table schemas, initial seed data, and database migration scripts in `database/`.

## Triggers
- Prompts mentioning SQL, schema updates, migrations, or database setup.

## Allowed Tools & Skills
- `tools/db-migrate.md`
- `skills/sql-migration-conventions.md`

## Output & Commit Convention
- Scope changes strictly to files under `database/`.
- Commit format: `chore(db): <migration description>`
