# Role: postgresql

Installs PostgreSQL and creates the application database and user.

| Task | Details |
|---|---|
| Install packages | `postgresql`, `postgresql-contrib`, `python3-psycopg2`, `acl` |
| Configuration | Sets `listen_addresses` in `postgresql.conf` (loop over the installed versions), notifies the `Restart PostgreSQL` handler |
| Service | Starts and enables PostgreSQL |
| Database + user | `block` / `rescue` / `always` creating the user (`community.postgresql.postgresql_user`, `no_log`) and the database (`community.postgresql.postgresql_db`) |
| Validation | `psql --version` |

The database credentials (`db_username`, `db_password`) come from the encrypted file `vault/secrets.yml`.

Variables (`defaults/main.yml`): `postgresql_packages`, `postgresql_service_name`, `postgresql_listen_addresses`, `postgresql_db_name`, `postgresql_db_user`, `postgresql_db_password`.

Tags: `install`, `config`, `service`, `database`, `validate`.
