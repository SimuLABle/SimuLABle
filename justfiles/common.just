set default-list

set unstable
set lists

set dotenv-filename := ['.env', '.env.local', '.env.database', '.env.database.local', '.env.test', '.env.test.local']

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]
