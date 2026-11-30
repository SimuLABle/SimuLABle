import 'common.just'

set working-directory := '..'

alias b := build
[arg('RELEASE', long='release', short='r', value='--release')]
[arg('VERBOSE', long='verbose', short='v', value='--verbose')]
build RELEASE='' VERBOSE='':
    cargo build --manifest-path backend/Cargo.toml --workspace {{ RELEASE }} {{ VERBOSE }}

alias s := start
[arg('RELEASE', long='release', short='r', value='--release')]
start BINARY='' RELEASE='':
    cargo run --manifest-path backend/Cargo.toml {{ RELEASE }} --bin {{ BINARY }}

alias l := lint
[env('RUSTFLAGS', '-Dwarnings')]
lint:
    cargo fmt --all --check
    cargo clippy --manifest-path backend/Cargo.toml --workspace --all-targets --all-features

alias t := test
[arg('ENGINE', long='engine', short='e', value='-p engine-core --lib')]
test ENGINE='':
    cargo test --manifest-path backend/Cargo.toml --workspace {{ ENGINE }}
