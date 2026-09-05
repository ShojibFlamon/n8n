#!/bin/bash
set -e
set -u

function create_user_and_database() {
local database=$1
echo "  Creating database '$database'"
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL
CREATE DATABASE $database;
GRANT ALL PRIVILEGES ON DATABASE $database TO $POSTGRES_USER;
EOSQL
}

# এখানে আমরা n8nrnd ডাটাবেজটি তৈরি করছি
create_user_and_database "n8nrnd"
