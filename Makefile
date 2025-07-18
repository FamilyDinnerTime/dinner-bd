migrate: migrate

migrate-dev: migrate-dev

migrate: prepare
	docker-compose -p db run psql-cli bash -c "psql -U postgres -h db -c \"CREATE DATABASE ${POSTGRESQL_DATABASE}\""
	docker-compose -p db run psql-cli bash -c "psql -U postgres -h db ${POSTGRESQL_DATABASE} -c 'CREATE EXTENSION \"uuid-ossp\"'"

	docker-compose -p db run flyway -url=jdbc:postgresql://db:5432/${POSTGRESQL_DATABASE} -user=postgres -password=postgres -locations=filesystem:/migrations/ -schemas=public migrate

migrate-dev:
	docker-compose -p db run -v "${PWD}/flyway:/migrations" flyway -url=jdbc:postgresql://db:5432/${POSTGRESQL_DATABASE} -user=postgres -password=postgres -locations=filesystem:/migrations/ -schemas=public migrate

prepare: build clean start

start:
	docker-compose -p db run --rm waiter db:5432 -- echo "db is up"

clean:
	docker-compose -p db stop
	docker-compose -p db rm -f

build:
	docker-compose -p db build

commit-image:
	docker-compose -p db stop
	docker commit db_db_1 ${IMAGE_NAME}