set default-list
set working-directory := '..'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

alias db := database
database +ACTIONS='up':
    docker compose --env-file .env.database -f compose.db.yml {{ ACTIONS }} db

alias pga := pgadmin
pgadmin +ACTIONS='up':
    docker compose --env-file .env.database -f compose.db.yml {{ ACTIONS }} pgadmin
