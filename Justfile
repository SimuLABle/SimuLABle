import 'justfiles/common.just'

mod front 'justfiles/front.just'
mod back 'justfiles/back.just'
mod database 'justfiles/database.just'
mod docker 'justfiles/docker.just'

[parallel]
up: front::install back::build

alias n := npm
[arg('FRONTEND', long='frontend', short='f', value='--workspace=frontend')]
npm FRONTEND='' +COMMAND='help':
    npm {{ COMMAND }} {{ FRONTEND }}

alias c := cargo
cargo +COMMAND='help':
    cargo {{ COMMAND }}

cicd: lint build test
    @printf '{{ GREEN }}Success:{{ RESET }} Your code passed! You may commit now :D\n'

[parallel]
build: front::build back::build

[parallel]
start: front::start (back::start 'backend') (back::start 'engine-service')

[parallel]
lint: front::lint back::lint

[parallel]
test: front::test back::test

alias f := front
alias fi := front::install
alias fng := front::angular
alias fb := front::build
alias fs := front::start
alias fw := front::watch
alias fl := front::lint
alias ft := front::test

alias b := back
alias bb := back::build
alias bs := back::start
alias bl := back::lint
alias bt := back::test

alias db := database
alias dbu := database::url
alias dbm := database::migrate
alias dbr := database::refresh
alias dbf := database::fresh

alias d := docker
alias ddb := docker::database
alias dpga := docker::pgadmin
