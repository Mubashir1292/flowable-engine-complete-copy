# Flowable Docker Setup - Step by Step Guide

## What's Running

Your Flowable stack now includes:

1. **PostgreSQL Database** (Port 5432)
   - Database: flowable
   - User: flowable
   - Password: flowable

2. **Flowable All-in-One** (Port 8080)
   - Web UI (Modeler, Task, Admin)
   - REST API
   - All applications in one container

---

## Access the Applications

### 1. Flowable Web Interface (Main Access)
**URL:** http://localhost:8080

**Login Credentials:**
- Username: `admin`
- Password: `test`

This gives you access to:
- **Modeler** - Design processes and forms
- **Task** - Manage tasks and workflows
- **Admin** - System administration

### 2. REST API (for programmatic access)
**Base URL:** http://localhost:8080/flowable-rest/

**Authentication:** Basic Auth
- Username: `rest-admin`
- Password: `test`

**Key Endpoints:**
- Process definitions: `GET /flowable-rest/service/repository/process-definitions`
- Deploy process: `POST /flowable-rest/service/repository/deployments`
- Start process: `POST /flowable-rest/service/runtime/process-instances`
- Task queries: `GET /flowable-rest/service/runtime/tasks`

### 3. API Documentation (Swagger)
**URL:** http://localhost:8080/flowable-rest/docs/

Interactive API explorer with authentication.

---

## Step-by-Step Workflow

### Step 1: Access the Web UI
1. Open browser → http://localhost:8080
2. Login with `admin` / `test`
3. You'll see the dashboard with access to Modeler, Task, and Admin apps

### Step 2: Design a Process (in Modeler)
1. Click **Modeler** tab
2. Click **Create new process**
3. Design your workflow using drag-and-drop
4. Save and publish

### Step 3: Deploy the Process
1. Once saved, click **Deploy** button
2. Process is now available in the runtime

### Step 4: Start an Instance
1. Go to **Task** app
2. View running processes and instances
3. Start new instances of your published processes

### Step 5: Test via REST API
```bash
# Get all process definitions
curl -u rest-admin:test http://localhost:8080/flowable-rest/service/repository/process-definitions

# Start a new process instance
curl -u rest-admin:test -X POST \
  -H "Content-Type: application/json" \
  -d '{"processDefinitionKey":"myProcess"}' \
  http://localhost:8080/flowable-rest/service/runtime/process-instances
```

---

## Docker Compose Commands

### Start all services
```bash
docker compose up -d
```

### Stop all services (keep data)
```bash
docker compose down
```

### Stop and delete all data (reset everything)
```bash
docker compose down -v
```

### View logs
```bash
docker compose logs -f flowable
```

### View database logs
```bash
docker compose logs -f postgres
```

### Access PostgreSQL directly
```bash
docker compose exec postgres psql -U flowable -d flowable
```

---

## Troubleshooting

### Flowable not responding (504/timeout)
The application is still starting up. Wait 60-90 seconds and refresh.

```bash
# Check logs
docker compose logs flowable | tail -30
```

### Port 8080 already in use
Edit `docker-compose.yml`:
```yaml
ports:
  - "8081:8080"  # Change to any available port
```

Then restart:
```bash
docker compose down
docker compose up -d
```

### Database connection error
Ensure PostgreSQL is healthy:
```bash
docker compose ps
docker compose logs postgres
```

### Can't login to web UI
- Username: `admin` (not rest-admin)
- Password: `test`
- These are the default credentials set in docker-compose.yml

### Reset credentials
Edit `docker-compose.yml` environment variables, then:
```bash
docker compose down -v
docker compose up -d
```

---

## Next Steps

- **Add your own process definitions** - Design processes in Modeler
- **Create custom forms** - Use the form designer in Modeler
- **Set up email notifications** - Configure SMTP in Admin settings
- **Connect external systems** - Use REST API for integrations
- **Implement business logic** - Add Java delegates for custom logic
- **Set up user/group management** - Configure identity link tables
- **Add LDAP/SSO** - Uncomment LDAP settings for enterprise auth

---

## File Structure

```
flowable-engine/
├── docker-compose.yml      # All services configuration
├── Dockerfile.build        # For building from source (alternative)
├── .dockerignore            # Build optimization
├── postgres_data/           # PostgreSQL data volume
└── [source code]
```

---

## Key Ports

| Service | Port | Purpose |
|---------|------|---------|
| PostgreSQL | 5432 | Database (internal + exposed) |
| Flowable UI | 8080 | Web interface + REST API |

---

## Default Credentials

| App | Username | Password |
|-----|----------|----------|
| Web UI | admin | test |
| REST API | rest-admin | test |
| Database | flowable | flowable |

**Change these in production!**
