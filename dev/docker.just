set default-list

set unstable
set lists

set dotenv-filename := ["docker.env.example", "docker.env"]

[windows]
@_require-host:

[unix]
@_require-host:
    [ "${DOCKERIZED:-0}" != 1 ] || { printf 'You cannot do this action while being in the dev env.\n' >&2; exit 1; }

alias db := database
database +ACTIONS='up': _require-host
    docker compose -f compose.db.yml {{ ACTIONS }} db

alias pga := pgadmin
pgadmin +ACTIONS='up': _require-host
    docker compose -f compose.db.yml {{ ACTIONS }} pgadmin
