import 'common.just'

set working-directory := '..'

alias db := database
database +ACTIONS='up':
    docker compose --env-file .env.database -f compose.db.yml {{ ACTIONS }} db

alias pga := pgadmin
pgadmin +ACTIONS='up':
    docker compose --env-file .env.database -f compose.db.yml {{ ACTIONS }} pgadmin
