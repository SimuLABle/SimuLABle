set working-directory := '..'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

[default]
[doc('(default if no recipe provided)')]
cargo *COMMAND:
    cargo {{ COMMAND }}

alias b := build
build:
    cargo build
