set default-list

set unstable
set lists

set dotenv-filename := ['.env', '.env.local', '.env.database', '.env.database.local', '.env.test', '.env.test.local']

[unix]
export RUST_ICU_MAJOR_VERSION_NUMBER := `pkg-config --modversion icu-uc | cut -d. -f1`

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]
[windows]
set script-interpreter := ["powershell.exe", "-NoLogo", "-Command"]

export RESET := '\033[0m'
export RED := '\033[31m'
export GREEN := '\033[32m'
export YELLOW := '\033[33m'
export BLUE := '\033[34m'
export CYAN := '\033[36m'
export BOLD := '\033[1m'

# Since it is supposed to only fail when we are in the dev env, we won't ever use the windows equivalent
[windows]
@_require-host:

[unix]
@_require-host:
    [ "${DOCKERIZED:-0}" != 1 ] || { printf 'You cannot do this action while being in the dev env.\n' >&2; exit 1; }
