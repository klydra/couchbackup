# couchbackup

A collection of small scripts in containers to backup and restore a CouchDB database.\
Initialization of the database Initialization Script of [obsidian-livesync](https://github.com/vrtmrz/obsidian-livesync) on the couchdb database.\
Backup and Restore is done by the [couchdb-dump](https://github.com/danielebailo/couchdb-dump) cli script, that backs up the couchdb database with attachments to a single file while the database keeps running.

## Usage

- Copy `.env.example` to `.env` and adjust the values to your needs.
- Run `docker compose up -d` to start the CouchDB container.

- Run `docker compose run --rm init` to start a temporary container that initializes the database.
- Run `docker compose run --rm backup` to start a temporary container that backs up the database to the specified backup file.
  - You can run this command periodically to backup the database.
  - If you want different behavior, you can easily adjust the command in the `docker-compose.yml` file, without rebuilding the containers.
- Run `docker compose run --rm restore` to start a temporary container that restores the database from the specified backup file.
  - If you want different behavior, you can easily adjust the command in the `docker-compose.yml` file, without rebuilding the containers.
