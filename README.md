# Arkiv L2 Stack Runner

This is a collection of docker compose and scripts to run the Arkiv L2 development stack.

## Requirements

- Docker
- Go (chain only)
- Rust (chain only)
- Foundry (chain only)

## Requirements

- Docker
- Go (chain only)
- Rust (chain only)
- Foundry (chain only)

## Config

Copy `.env.example` to `.env`:

```bash
cp .env.example .env
```

Available components are defined in `.env` file under `COMPOSE_PROFILES` variable:

- `backend` - blockscout backend
- `frontend` - blockscout frontend
- `services` - blockscout rs services (smart-contract-verifier, user-ops-indexer, sig-provider)

***Before changing components in `.env`, you need to stop the containers.***

See also `envs/*` for configuration of each service. Make sure you harden CORS config for production deployments - these samples open it for all origins.

## Usage 

Change image tags:

You can change docker image tags by setting proper variables in `.env` file (available variables are in .env.example)

Keep in mind compatibility matrix of backend and frontend:
https://docs.blockscout.com/setup/requirements/back-front-compatibility-matrix


Init submodules:

```bash
# git submodule update --init --recursive
make sub-init
```

Run chain:

```bash
# bash ./golem-base-dbchains/start-dbchain.sh
make chain-run
```

Run stack:

```bash
# docker compose up -d
make run
```

## Customization

### Envs

You can copy default envs from `envs/default/` to e.g. `envs/dev/` and modify them to your needs. Then set `ENV_DIR=dev` in `.env` file.

### Services modification

Create `docker-compose.override.yml` file and modify services as you need. This file is picked automatically by docker compose.

example `docker-compose.override.yml`:

```yaml
services:
  backend:
    build:
      context: ./blockscout
      dockerfile: docker/Dockerfile
    ports:
      - 4123:4000
```