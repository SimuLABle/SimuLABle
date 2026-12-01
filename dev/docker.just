set default-list

[windows]
@_require-host:

[unix]
@_require-host:
    [ "${DOCKERIZED:-0}" != 1 ] || { printf 'You cannot do this action while being in the dev env.\n' >&2; exit 1; }

set working-directory := '..'

alias db := database
database +ACTIONS='up': _require-host
    docker compose -f compose.db.yml {{ ACTIONS }} db

alias pga := pgadmin
pgadmin +ACTIONS='up': _require-host
    docker compose -f compose.db.yml {{ ACTIONS }} pgadmin
