set default-list
set working-directory := '..'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

cargo *COMMAND:
    cargo {{ COMMAND }}

alias b := build
[arg('RELEASE', long='release', short='r', value='--release')]
[arg('VERBOSE', long='verbose', short='v', value='--verbose')]
build RELEASE='' VERBOSE='':
    cargo build --workspace {{ RELEASE }} {{ VERBOSE }}

alias s := start
[arg('RELEASE', long='release', short='r', value='--release')]
start RELEASE='' BINARY='':
    cargo run {{ RELEASE }} --bin {{ BINARY }}

alias l := lint
lint:
    cargo clippy --workspace --all-targets --all-features

alias t := test
test:
    cargo test --workspace --verbose
