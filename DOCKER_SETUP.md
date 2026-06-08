# Quick Start Guide for Flowable with Docker Compose

## Prerequisites
- Docker Desktop installed and running

## Quick Start

### Option 1: Using Pre-built Image (Recommended - 30 seconds)
```bash
docker compose up
```

This starts:
- PostgreSQL database on port 5432
- Flowable REST API on port 8080

Access Flowable:
- URL: http://localhost:8080/flowable-rest/
- Swagger API docs: http://localhost:8080/flowable-rest/docs/
- Default credentials: rest-admin / test

### Option 2: Build from Your Source Code
1. Edit `docker-compose.yml` and uncomment Option 2 (comment out Option 1)
2. Run: `docker compose up --build`

This builds the complete Flowable project from your source code.

## Common Commands

Start services:
```bash
docker compose up -d
```

Stop services:
```bash
docker compose down
```

View logs:
```bash
docker compose logs -f flowable
```

View database logs:
```bash
docker compose logs -f postgres
```

Stop and remove everything (including database):
```bash
docker compose down -v
```

Access PostgreSQL directly:
```bash
docker compose exec postgres psql -U flowable -d flowable
```

## Database

- Host: localhost (or `postgres` from within containers)
- Port: 5432
- Database: flowable
- User: flowable
- Password: flowable

Initial database schema is created automatically on first run.

## Troubleshooting

### Port already in use
If port 8080 or 5432 is already in use, edit `docker-compose.yml`:
```yaml
ports:
  - "8080:8080"  # Change first number to 8081, 8082, etc
```

### Container won't start
```bash
docker compose logs flowable
docker compose logs postgres
```

### Rebuild the image
```bash
docker compose down
docker compose up --build
```
