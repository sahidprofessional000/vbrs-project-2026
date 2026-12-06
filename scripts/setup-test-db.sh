#!/bin/sh
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
if [ -f "$ROOT_DIR/.env" ]; then
  export $(grep -v '^#' "$ROOT_DIR/.env" | grep -E '^(DB_USER|DB_PASSWORD)=' | xargs)
fi

DB_USER="${DB_USER:-vbrs_admin}"
export PGPASSWORD="${DB_PASSWORD:?Set DB_PASSWORD in .env before running setup-test-db.sh}"

EXISTS=$(psql -U "$DB_USER" -h localhost -d postgres -tAc "SELECT 1 FROM pg_database WHERE datname='vbrs_test_db'")

if [ "$EXISTS" = "1" ]; then
  echo "vbrs_test_db already exists. Recreating fresh..."
  dropdb -U "$DB_USER" -h localhost vbrs_test_db
fi

echo "Creating clean vbrs_test_db..."
createdb -U "$DB_USER" -h localhost vbrs_test_db
echo "vbrs_test_db created successfully."
