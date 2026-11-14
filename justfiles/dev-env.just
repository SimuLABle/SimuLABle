import 'common.just'

set working-directory := '..'

alias b := build
[cache(inputs='Dockerfile')]
[script]
build: _require-host
    docker build --tag simulable/dev-env .

alias u := up
[arg('DETACH', short='d', value='-d')]
[arg('IN', long='in', short='i', value='docker exec -it simulable-dev-env sh')]
up DETACH='' IN='': _require-host build
    docker compose up {{ DETACH }} {{ if DETACH == '' && IN != '' { '-d' } }}
    {{ IN }}

alias d := down
[arg('VOLUME', short='v', value='-v')]
down VOLUME='': _require-host
    docker compose down {{ VOLUME }}

alias i := in
in: _require-host
    docker exec -it simulable-dev-env sh

alias o := out
out:
    @printf '%s\n' "{{ if env('DOCKERIZED', '0') == '1' { "Use 'exit' to exit the dev env." } else { "You're not in the dev env." } }}"

alias cd := clear-data
clear-data: _require-host
    docker compose down -v db
    docker compose up db -d

alias cc := clear-cache
clear-cache: _require-host
    docker compose down -v dev-env
    docker compose up dev-env -d
