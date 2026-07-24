#!/usr/bin/env bash
set -euo pipefail
MYSQL_USER="${MYSQL_USER:-root}"
MYSQL_HOST="${MYSQL_HOST:-localhost}"
MYSQL_PORT="${MYSQL_PORT:-3306}"
MYSQL_CMD=(mysql -u"$MYSQL_USER" -h"$MYSQL_HOST" -P"$MYSQL_PORT" -p)
files=(
 sql/00_environment/00_create_database.sql
 sql/01_schema/01_tables.sql
 sql/01_schema/02_indexes.sql
 sql/02_data_generation/01_generate_data.sql
 sql/03_views/01_views.sql
 sql/04_functions/01_functions.sql
 sql/05_procedures/01_procedures.sql
 sql/06_triggers/01_triggers.sql
 sql/00_environment/99_validate.sql
)
for f in "${files[@]}"; do echo "Running $f"; "${MYSQL_CMD[@]}" < "$f"; done
echo "NEXUS installation completed."
