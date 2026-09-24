# SimuLABle

SimuLABle, une plateforme de développement et d'apprentissage pour les automates.
*(A development and learning platform for automata.)*

## Stack

| Layer | Tech |
|---|---|
| Frontend | Angular |
| Backend (data API) | Axum + SeaORM |
| Simulation engine | Axum service, backed by a framework-free `engine-core` lib |
| Database | PostgreSQL (not wired up yet) |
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

**Prerequisites**: Rust (stable, 2024 edition) and Cargo, Node.js + npm.

```bash
# clone, then from the repo root:
npm install               # installs frontend deps (npm workspaces)
cargo build --workspace   # builds all Rust crates
```

Run the backend:
```bash
cargo run -p backend
# → http://127.0.0.1:3000
```

Run the frontend:
```bash
npm run start --workspace=frontend
```

`db` isn't runnable standalone yet; it has no live database to connect to until Postgres + `entity`/`migration` are in place.

## Branching model

Git Flow: `master` tracks production, `develop` is the integration branch, `feature/*` branches off and back into `develop`, `release/*` branches off `develop` into `master` for final checks before a release, and `hotfix/*` branches off `master` directly for urgent fixes.

## Roadmap

Short version: entity/migration and a real hello-world job flow between `backend` and `engine-service` come next, then tests, then the standalone `engine-cli` with cross-platform builds, then the `viewer`, then Docker Compose for the full local stack. See `docs/project-roadmap.md` for the full phase-by-phase plan.

## Authors

Built as part of a BUT3 SAE project by a team of three.
