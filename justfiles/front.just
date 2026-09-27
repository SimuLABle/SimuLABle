set default-list
set working-directory := '..'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

run *COMMAND:
    npm run {{ COMMAND }} --workspace=frontend

alias i := install
install:
    npm i --workspace=frontend

alias ng := angular
angular *COMMAND:
    npm run ng {{ COMMAND }} --workspace=frontend
