import 'common.just'

set working-directory := '..'

alias db := database
database +ACTIONS='up': _require-host
    docker compose -f compose.db.yml {{ ACTIONS }} db

alias pga := pgadmin
pgadmin +ACTIONS='up': _require-host
    docker compose -f compose.db.yml {{ ACTIONS }} pgadmin
