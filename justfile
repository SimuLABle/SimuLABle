mod frontend
mod backend
mod engine
mod docker 'justfiles/docker.just'
mod dev-env 'justfiles/dev-env.just'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

[parallel]
up: frontend::install backend::build

cicd: lint build test
    @printf '{{ GREEN }}Success:{{ NORMAL }} Your code passed! You may commit now :D\n'

[parallel]
build: frontend::build backend::build

[parallel]
start: frontend::start backend::start engine::start

[parallel]
lint: frontend::lint backend::lint

[parallel]
test: frontend::test backend::test

alias front := frontend
alias f := frontend
alias fi := frontend::install
alias fng := frontend::angular
alias fb := frontend::build
alias fs := frontend::start
alias fw := frontend::watch
alias fl := frontend::lint
alias ft := frontend::test

alias back := backend
alias b := backend
alias bb := backend::build
alias bs := backend::start
alias bl := backend::lint
alias bt := backend::test

alias db := backend::database
alias dbu := backend::database::url
alias dbm := backend::database::migrate
alias dbr := backend::database::refresh
alias dbf := backend::database::fresh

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
