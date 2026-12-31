#!/bin/sh
set -eu

psql -v ON_ERROR_STOP=1 \
  --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
  --set db_pass="$DB_PASS" --set biz_db_pass="$BIZ_DB_PASS" <<'SQL'
SELECT format('CREATE ROLE bonitauser LOGIN PASSWORD %L', :'db_pass') \gexec
SELECT format('CREATE ROLE businessuser LOGIN PASSWORD %L', :'biz_db_pass') \gexec
CREATE DATABASE bonitadb OWNER bonitauser;
CREATE DATABASE businessdb OWNER businessuser;
SQL
