# NEXUS - E-Commerce Supply Chain and Customer Intelligence Platform

A portfolio-ready, intermediate MySQL 8.0 project designed for Data Analyst, Data Science, AI/ML data preparation, Software Engineering, and Management internship discussions.

## Verified design targets
- 18 interconnected tables
- About 150,000+ generated business rows
- 100 explained SQL queries
- 10 views
- 5 stored procedures
- 3 stored functions
- 4 triggers

## Requirements
- MySQL 8.0.18 or newer (`EXPLAIN ANALYZE` requires MySQL 8.0.18+)
- MySQL Workbench or MySQL command-line client

## Recommended execution order
1. `sql/00_environment/00_create_database.sql`
2. `sql/01_schema/01_tables.sql`
3. `sql/01_schema/02_indexes.sql`
4. `sql/02_data_generation/01_generate_data.sql`
5. `sql/03_views/01_views.sql`
6. `sql/04_functions/01_functions.sql`
7. `sql/05_procedures/01_procedures.sql`
8. `sql/06_triggers/01_triggers.sql`
9. `sql/00_environment/99_validate.sql`

Linux one-command installation:
```bash
chmod +x run_all.sh
MYSQL_USER=root ./run_all.sh
```

## Learning order
Start with the schema and 25 beginner queries. Continue with joins and subqueries, then views, CTEs, window functions, procedures, triggers, transactions, and indexing. Do not memorise all 100 queries; understand the business question and SQL pattern.

## Important honesty note
The files were statically reviewed and designed for MySQL 8.0. A live MySQL server was not available in the artifact environment. Run `99_validate.sql` after installation and only use confirmed row counts in your resume.
