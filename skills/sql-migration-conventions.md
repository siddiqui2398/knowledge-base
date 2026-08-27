# SQL Migration Conventions

Guidelines for SQL schema and seed files:

- Place schema creation and table definitions in `database/schema.sql`.
- Use snake_case for table and column names.
- Include `IF NOT EXISTS` clauses on table creation scripts.
- Store sample initial data in `database/seed-data.sql`.
