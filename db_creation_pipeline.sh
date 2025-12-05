#!/bin/bash

DB=tpch
USER=postgres
FOLDER=$(pwd)/schema

# 1. Drop + recreate DB
dropdb --if-exists $DB
createdb -O $USER $DB

# 2. Run schema creation
psql -U $USER -d $DB -f $FOLDER/01_table_creation.sql
psql -U $USER -d $DB -f $FOLDER/02_add_foreign_keys.sql

# 3. Load data
psql -U $USER -d $DB -f $FOLDER/03_query_populate_DB.sql

# 4. Run checks
psql -U $USER -d $DB -f $FOLDER/04_perform_checks.sql

echo "Pipeline completed successfully!"
