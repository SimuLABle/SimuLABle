set default-list

set unstable
set lists

set dotenv-filename := ['.env', '.env.local', '.env.database', '.env.database.local', '.env.test', '.env.test.local']

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

RESET := '\033[0m'
RED := '\033[31m'
GREEN := '\033[32m'
YELLOW := '\033[33m'
BLUE := '\033[34m'
CYAN := '\033[36m'
BOLD := '\033[1m'
