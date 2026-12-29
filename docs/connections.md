# Connections

```
crm-web -> crm-api -> database
                 -> queue -> crm-worker
                 -> crm-notify
```

| From | To | Why |
| --- | --- | --- |
| crm-web | crm-api | The browser app reads and writes CRM data |
| crm-api | database | The API stores accounts, contacts, and deals |
| crm-api | queue | The API places a background job |
| crm-worker | queue | The worker takes the next job |
| crm-api | crm-notify | The API asks for an email or a message |

The same diagram helps infrastructure. The API needs the database and the queue. The worker needs the queue. The web app needs a route to the API.
