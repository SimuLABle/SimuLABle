set working-directory := '..'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

[default]
[doc('(default if no recipe provided)')]
cargo *COMMAND:
    cargo {{ COMMAND }}

alias b := build
[arg('RELEASE', long='release', short='r', value='--release')]
[arg('VERBOSE', long='verbose', short='v', value='--verbose')]
build RELEASE='' VERBOSE='':
    cargo build --workspace {{ RELEASE }} {{ VERBOSE }}

alias r := run
[arg('RELEASE', long='release', short='r', value='--release')]
run RELEASE='' BINARY='':
    cargo run {{ RELEASE }} --bin {{ BINARY }}

alias c := check
check:
    cargo clippy --workspace --all-targets --all-features

alias t := test
test:
    cargo test --workspace --verbose
