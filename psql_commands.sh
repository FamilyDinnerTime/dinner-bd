#!/bin/sh

docker exec db bash -c "psql -U postgres -h localhost ${POSTGRESQL_DATABASE} -c 'CREATE EXTENSION IF NOT EXISTS \"uuid-ossp\"'"
