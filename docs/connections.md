# Connections

```
acme-prod-crm-web -> acme-prod-crm-api -> database
                                   -> queue -> acme-prod-crm-worker
                                   -> acme-prod-crm-notify
```

| From | To | Why |
| --- | --- | --- |
| acme-prod-crm-web | acme-prod-crm-api | The browser app reads and writes CRM data |
| acme-prod-crm-api | database | The API stores accounts, contacts, and deals |
| acme-prod-crm-api | queue | The API places a background job |
| acme-prod-crm-worker | queue | The worker takes the next job |
| acme-prod-crm-api | acme-prod-crm-notify | The API asks for an email or a message |

The same diagram helps infrastructure. The API needs the database and the queue. The worker needs the queue. The web app needs a route to the API.
