set working-directory := '..'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

[default]
[doc('(default if no recipe provided)')]
cargo *COMMAND:
    cargo {{ COMMAND }}

alias b := build
[arg('FLAGS', pattern='--verbose|(-r|--release)')]
build *FLAGS:
    cargo build --workspace {{ FLAGS }}

alias r := run
[arg('RELEASE', long='release', short='r', value='--release')]
run BINARY='' *RELEASE:
    cargo run {{ RELEASE }} --bin {{ BINARY }}

alias c := check
check:
    cargo clippy --workspace --all-targets --all-features

alias t := test
test:
    cargo test --workspace --verbose
