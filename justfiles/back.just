set working-directory := '..'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

[default]
cargo *COMMAND:
    cargo {{ COMMAND }}

alias b := build
build:
    cargo build
