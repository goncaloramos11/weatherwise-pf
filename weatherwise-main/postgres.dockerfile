FROM postgres:15.1-alpine

COPY sql_scripts/*.sql /docker-entrypoint-initdb.d/
