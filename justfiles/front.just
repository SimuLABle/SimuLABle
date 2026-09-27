set default-list
set working-directory := '..'

[windows]
set shell := ["powershell.exe", "-NoLogo", "-Command"]

[default]
[doc('(default if no recipe provided)')]
npm-run *COMMAND:
    npm run {{ COMMAND }}

alias i := install
install:
    npm i --workspace=frontend

alias ng := angular
angular *COMMAND:
    npm run ng {{ COMMAND }} --workspace=frontend
