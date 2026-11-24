import 'common.just'

set working-directory := '..'

run *COMMAND:
    npm --prefix=frontend run {{ COMMAND }}

alias i := install
[arg('LEGACY', long='legacy-peer-deps', short='L', value='--legacy-peer-deps')]
[arg('SAVE-DEV', long='save-dev', short='D', value='--save-dev')]
install SAVE-DEV='' LEGACY='' *PACKAGES:
    npm --prefix=frontend i {{ SAVE-DEV }} {{ LEGACY }} {{ PACKAGES }}

alias ng := angular
angular *COMMAND:
    npm --prefix=frontend run ng {{ COMMAND }}

alias b := build
build:
    npm --prefix=frontend run build

alias s := start
start:
    npm --prefix=frontend run start -- --host ${FRONTEND_HOST:-127.0.0.1} --port ${FRONTEND_PORT:-4200}

alias w := watch
watch:
    npm --prefix=frontend run watch

alias l := lint
lint:
    npm --prefix=frontend run lint

alias t := test
[arg('WATCH', long='watch', short='w', value='--watch=true')]
test WATCH='':
    npm --prefix=frontend run test -- --watch=false {{ WATCH }}