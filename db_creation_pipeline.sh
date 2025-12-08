#!/bin/bash

set -e

DB=tpch
USER=postgres
FOLDER=$(pwd)/schema

createuser -s $USER || true

# 1. Drop + recreate DB
dropdb --if-exists $DB
createdb -O $USER $DB
echo "Database $DB created."
echo ""

# 2. Run schema creation
psql -U $USER -d $DB -f $FOLDER/01_table_creation.sql
echo "Tables created."
psql -U $USER -d $DB -f $FOLDER/02_add_foreign_keys.sql
echo "Foreign keys added."
echo ""

# 3. Load data
psql -U $USER -d $DB -f $FOLDER/03_query_populate_DB.sql
echo "Data loaded into tables."
echo ""

# 4. Run checks
psql -U $USER -d $DB -f $FOLDER/04_perform_checks.sql
echo "Checks performed."
echo ""

echo "Pipeline completed successfully!"
