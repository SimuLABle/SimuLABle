set default-list
set working-directory := '..'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

run *COMMAND:
    npm run {{ COMMAND }} --workspace=frontend

alias i := install
[arg('SAVE-DEV', long='save-dev', short='D', value='--save-dev')]
install SAVE-DEV='' *PACKAGES:
    npm i {{ SAVE-DEV }} {{ PACKAGES }} --workspace=frontend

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
test:
    npm run test --workspace=frontend
