[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

db +STATUS='up':
    docker compose --env-file .env.database -f compose.db.yml {{ STATUS }}
