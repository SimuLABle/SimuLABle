import 'justfiles/common.just'

mod front 'justfiles/front.just'
mod back 'justfiles/back.just'
mod database 'justfiles/database.just'
mod docker 'justfiles/docker.just'
mod dev-env 'justfiles/dev-env.just'
mod generate 'justfiles/generate.just'

[parallel]
up: front::install back::build

alias n := npm
npm +COMMAND='help':
    npm --prefix=frontend {{ COMMAND }}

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

alias de := dev-env
alias deb := dev-env::build
alias deu := dev-env::up
alias ded := dev-env::down
alias dei := dev-env::in
alias deo := dev-env::out
alias decd := dev-env::clear-data
alias decc := dev-env::clear-cache
