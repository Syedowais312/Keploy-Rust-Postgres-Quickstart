# Rust + Postgres Quickstart with Keploy

This is a beginner‑friendly, end‑to‑end example showing how to build a small Rust REST API with Postgres, run it locally or with Docker Compose, and use Keploy to record and replay API calls and DB interactions.

## What You’ll Build
- A simple Users API on Axum (create/list users)
- Postgres with a single table
- Migrations auto‑run on startup
- Keploy record & replay for deterministic testing

## Prerequisites
- Rust (stable) and Cargo
- Docker and Docker Compose (for containerized setup)
- Keploy CLI installed locally (optional but recommended)

## Quick Start (Local, without Docker)
1) Copy `.env.example` to `.env` and set a valid `DATABASE_URL`.
2) Create the database and ensure Postgres is running.
3) Run:
   
   ```bash
   cargo run
   ```
4) Try the API:
   - Health:
     
     ```bash
     curl http://localhost:8080/health
     ```
   - Create user:
     
     ```bash
     curl -X POST http://localhost:8080/users \
       -H "Content-Type: application/json" \
       -d '{"name":"Ada","email":"ada@example.com"}'
     ```
   - List users:
     
     ```bash
     curl http://localhost:8080/users
     ```

## Quick Start (Docker Compose)
1) Build and run:
   
   ```bash
   docker compose up --build
   ```
2) Wait for `app` to start; migrations run automatically.
3) Use the same curl commands with `localhost:8080`.

## Keploy: Record and Replay
Keploy is agentless. It captures your app’s network and DB calls and generates test cases and mocks.

### Record (Local or Docker)
- Local:
  
  ```bash
  keploy record -c "cargo run" -o ./keploy
  ```
  In a separate terminal, call the API as shown above. Keploy stores captured testcases in `./keploy/`.

- Docker:
  
  ```bash
  keploy record -c "docker compose up --build" -o ./keploy
  ```
  Then run the same curl commands; Keploy records traffic and DB interactions.

### Replay / Test
- Local:
  
  ```bash
  keploy test -c "cargo run" -o ./keploy
  ```
- Docker:
  
  ```bash
  keploy test -c "docker compose up --build" -o ./keploy
  ```
Keploy replays the recorded calls and validates responses; DB calls are mocked to keep tests deterministic.

## API Overview
- `GET /health` → 200 OK
- `POST /users` → creates a user, returns the inserted record
- `GET /users` → returns all users

## Expected Outputs
- Health returns `{ "status": "ok" }`.
- Creating a user returns the full record including `id` and `created_at`.
- Listing users returns an array of records.
- Keploy record creates testcases under `./keploy/testcases`.
- Keploy test prints a summary of passed/failed testcases.

## Photos & Videos
- Screenshots: PLACEHOLDER (add images showing record and test runs)
- Demo video: PLACEHOLDER (add a short walkthrough)

## Troubleshooting
- Postgres connection errors: verify `DATABASE_URL` and that the DB is reachable.
- Port conflicts: change `APP_PORT` or container ports in `docker-compose.yml`.
- Keploy permissions: on Linux, ensure the Keploy CLI has required capabilities or run via Docker if preferred.

## Project Structure
- `src/` Rust application code
- `migrations/` database migrations
- `Dockerfile` container build
- `docker-compose.yml` app + DB
- `README.md` this guide
- `.env.example` environment variables sample

## End‑to‑End Summary
- Start the app (local or docker)
- Call the API to generate real traffic
- Record with Keploy while traffic flows
- Replay with Keploy to validate behavior deterministically

