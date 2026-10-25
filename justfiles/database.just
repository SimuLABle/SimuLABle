import 'common.just'

set working-directory := '..'

alias u := url
@url:
    printf "The URL for your current database would be :\n"
    printf "\tpostgres://${DATABASE_USER}:${DATABASE_PASS}@127.0.0.1:${DATABASE_PORT}/${DATABASE_NAME}\n"
