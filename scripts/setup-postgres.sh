#!/bin/sh
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
if [ -f "$ROOT_DIR/.env" ]; then
  export $(grep -v '^#' "$ROOT_DIR/.env" | grep -E '^(DB_USER|DB_PASSWORD|DB_NAME)=' | xargs)
fi

DB_USER="${DB_USER:-vbrs_admin}"
DB_NAME="${DB_NAME:-vbrs_db}"
DB_PASSWORD="${DB_PASSWORD:?Set DB_PASSWORD in .env before running setup-postgres.sh}"

IMG="/mnt/host/d/VEHICLE BRAKDOWN SYSTEM/pgdata.img"
MOUNT_DIR="/var/lib/postgresql/mnt"
DATA_DIR="/var/lib/postgresql/mnt/data"

mkdir -p "$MOUNT_DIR"
if ! mountpoint -q "$MOUNT_DIR"; then
  mount -o loop "$IMG" "$MOUNT_DIR"
fi

mkdir -p "$DATA_DIR"
mkdir -p /run/postgresql
chown -R postgres:postgres /run/postgresql
chown -R postgres:postgres "$MOUNT_DIR"
chmod 700 "$DATA_DIR"

if [ ! -f "$DATA_DIR/PG_VERSION" ]; then
  su - postgres -c "initdb -D '$DATA_DIR' -U postgres -A trust"
  echo "listen_addresses = '*'" >> "$DATA_DIR/postgresql.conf"
  echo "host all all 0.0.0.0/0 trust" >> "$DATA_DIR/pg_hba.conf"
  echo "host all all ::0/0 trust" >> "$DATA_DIR/pg_hba.conf"
fi

su - postgres -c "pg_ctl -D '$DATA_DIR' -l /var/lib/postgresql/logfile start" || true
sleep 2

su - postgres -c "psql -U postgres -tc \"SELECT 1 FROM pg_user WHERE usename = '$DB_USER'\"" | grep -q 1 || \
su - postgres -c "psql -U postgres -c \"CREATE USER $DB_USER WITH SUPERUSER PASSWORD '$DB_PASSWORD';\""

su - postgres -c "psql -U postgres -tc \"SELECT 1 FROM pg_database WHERE datname = '$DB_NAME'\"" | grep -q 1 || \
su - postgres -c "psql -U postgres -c \"CREATE DATABASE $DB_NAME OWNER $DB_USER;\""

echo "=== POSTGRESQL STATUS ==="
su - postgres -c "psql -U $DB_USER -d $DB_NAME -c 'SELECT current_user, current_database(), version();'"
