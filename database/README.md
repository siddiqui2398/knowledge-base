# Database Setup

Instructions for applying database scripts locally.

## Scripts Overview

- `schema.sql` - Defines table structures.
- `seed-data.sql` - Initial development data rows.

## Usage

Run against your target database instance (e.g. MySQL / PostgreSQL / H2):
```bash
mysql -u root -p my_db < schema.sql
mysql -u root -p my_db < seed-data.sql
```
