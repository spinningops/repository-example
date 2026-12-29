# acme-crm

CRM web, API, worker, and notification services.

This repository is the CRM monorepo example. One source repository deploys to more than one environment, so the name stays `acme-crm` and the environment stays in the deploy path.

## Services

- services/crm-web: browser app
- services/crm-api: product API
- services/crm-worker: background jobs
- services/crm-notify: email and message delivery

Each service has its own build and its own deploy.

## Connections

See [docs/connections.md](docs/connections.md).

## Run locally

Start the API, then the web app.

```bash
python3 services/crm-api/app.py
python3 -m http.server 8080 --directory services/crm-web
```

The worker and notify services can start after the API.

## Build

A push to Git starts the build. Each service has its own workflow in `.github/workflows/`.

- crm-web: `.github/workflows/build-crm-web.yml`
- crm-api: `.github/workflows/build-crm-api.yml`
- crm-worker: `.github/workflows/build-crm-worker.yml`
- crm-notify: `.github/workflows/build-crm-notify.yml`

A change in `services/crm-api` builds the API image. A change in `services/crm-web` builds the web image.

## Deploy

Each service folder has its own deploy. Deployment YAML files are in `deploy/`.

- crm-web: `deploy/crm-web/deployment.yaml`
- crm-api: `deploy/crm-api/deployment.yaml`
- crm-worker: `deploy/crm-worker/deployment.yaml`
- crm-notify: `deploy/crm-notify/deployment.yaml`

A dedicated infrastructure repository is only needed when this project requires its own cluster.
