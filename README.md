# SimuLABle

SimuLABle, une plateforme de développement et d'apprentissage pour les automates.
*(A development and learning platform for automata.)*

## Stack

| Layer | Tech |
|---|---|
| Frontend | Angular |
| Backend (data API) | Axum + SeaORM |
| Simulation engine | Axum service, backed by a framework-free `engine-core` lib |
| Database | PostgreSQL |
| Branching | Git Flow (`master` / `develop` / `feature/*` / `release/*` / `hotfix/*`) |

## Repo structure

```
SimuLABle/
├── Cargo.toml           # Rust workspace root
├── package.json         # JS workspace root (npm workspaces)
├── crates/
│   ├── backend/         # Axum data API; hello-world route only, for now
│   ├── db/              # SeaORM access layer, no framework deps
│   └── engine-core/     # simulation logic (currently empty scaffold)
│   └── engine-service/  # Axum adapter around engine-core
└── frontend/            # Angular app; default scaffold, no custom pages yet
```

## Getting started

**Prerequisites**: 
- Rust (stable, 2024 edition) and Cargo
- Node.js + npm
- Docker + Compose plugin (or PostgreSQL directly)
- Just

```bash
# install the command runner in order not to have to fight with commands
cargo install just
```

First, clone the repo using:
```bash
git clone https://github.com/ElPotatoCorp/SimuLABle.git
```

Then, install the dependencies:
```bash
just i # internally does both the commands below
```
**OR**
```bash
npm install               # installs frontend deps (npm workspaces)
cargo build --workspace   # builds all Rust crates
```

Launch the database first:
```bash
just ddb # alias: docker db
```
**OR**
```bash
docker compose --env-file .env.database -f compose.db.yml up db
```

Run back + front:
```bash
just start
```

**OR**

Run the backend:
```bash
cargo run -p backend
# → http://127.0.0.1:3000
```

Run the frontend:
```bash
npm run start --workspace=frontend
```

## Branching model

Git Flow: `master` tracks production, `develop` is the integration branch, `feature/*` branches off and back into `develop`, `release/*` branches off `develop` into `master` for final checks before a release, and `hotfix/*` branches off `master` directly for urgent fixes.

## Authors

Built as part of a BUT3 SAE project by a team of three.
