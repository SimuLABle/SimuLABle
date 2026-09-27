set default-list

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

mod front 'justfiles/front.just'
mod back 'justfiles/back.just'
mod docker 'justfiles/docker.just'

[parallel]
up: front::install back::build

alias f := front
alias fi := front::install
alias fng := front::angular

alias b := back
alias bb := back::build

alias d := docker
