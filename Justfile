set default-list

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

mod front 'justfiles/front.just'
mod back 'justfiles/back.just'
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

alias d := docker
alias ddb := docker::database
alias dpga := docker::pgadmin
