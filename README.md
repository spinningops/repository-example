# acme-prod-crm

CRM web, API, worker, and notification services.

Names follow `company-env-service`.

## Services

- services/acme-prod-crm-web: browser app
- services/acme-prod-crm-api: product API
- services/acme-prod-crm-worker: background jobs
- services/acme-prod-crm-notify: email and message delivery

Each service has its own build and its own deploy.

## Connections

See [docs/connections.md](docs/connections.md).

## Run locally

Start the API, then the web app.

```bash
python3 services/acme-prod-crm-api/app.py
python3 -m http.server 8080 --directory services/acme-prod-crm-web
```

## Build

A push to Git starts the build. Each service has its own workflow in `.github/workflows/`.

- acme-prod-crm-web: `.github/workflows/build-acme-prod-crm-web.yml`
- acme-prod-crm-api: `.github/workflows/build-acme-prod-crm-api.yml`
- acme-prod-crm-worker: `.github/workflows/build-acme-prod-crm-worker.yml`
- acme-prod-crm-notify: `.github/workflows/build-acme-prod-crm-notify.yml`

## Deploy

Each service folder has its own deploy. Deployment YAML files are in `deploy/`.

- acme-prod-crm-web: `deploy/acme-prod-crm-web/deployment.yaml`
- acme-prod-crm-api: `deploy/acme-prod-crm-api/deployment.yaml`
- acme-prod-crm-worker: `deploy/acme-prod-crm-worker/deployment.yaml`
- acme-prod-crm-notify: `deploy/acme-prod-crm-notify/deployment.yaml`
