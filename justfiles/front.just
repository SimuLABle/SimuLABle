import 'common.just'

set working-directory := '..'

run *COMMAND:
    npm run {{ COMMAND }} --workspace=frontend

alias i := install
[arg('SAVE-DEV', long='save-dev', short='D', value='--save-dev')]
install SAVE-DEV='' *PACKAGES:
    npm i {{ SAVE-DEV }} {{ PACKAGES }} --workspace=frontend
    npm run copy-taiga-icons --workspace=frontend

alias ng := angular
angular *COMMAND:
    npm run ng {{ COMMAND }} --workspace=frontend

alias b := build
build:
    npm run build --workspace=frontend

alias s := start
start:
    npm run start --workspace=frontend

alias w := watch
watch:
    npm run watch --workspace=frontend

alias l := lint
lint:
    npm run lint --workspace=frontend

alias t := test
[arg('WATCH', long='watch', short='w', value='--watch=true')]
test WATCH='':
    npx --workspace=frontend ng test --watch=false {{ WATCH }}
