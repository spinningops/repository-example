# Default image for local builds. Each service also has its own Dockerfile.
FROM python:slim
WORKDIR /app
COPY services/acme-prod-crm-api/app.py .
EXPOSE 8000
CMD ["python", "app.py"]
