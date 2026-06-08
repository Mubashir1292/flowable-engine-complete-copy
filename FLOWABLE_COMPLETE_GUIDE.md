# Flowable All-in-One Docker Setup - Complete Access Guide

## ✅ All Services Running

Your Flowable application is now fully deployed with all components:
- Task Application
- Modeler Application  
- Admin Application
- REST API

---

## 🌐 Access URLs

### 1. **Flowable Task App** (Main UI for task management)
**URL:** http://localhost:8080/flowable-task/

**Login:**
- Username: `admin`
- Password: `test`

Use this to view and manage tasks from running processes.

---

### 2. **Flowable Modeler App** (Design and deploy processes)
**URL:** http://localhost:8080/flowable-modeler/

**Login:**
- Username: `admin`
- Password: `test`

Use this to:
- Design BPMN processes
- Create forms
- Deploy process definitions
- Manage deployments

---

### 3. **Flowable Admin App** (System administration)
**URL:** http://localhost:8080/flowable-admin/

**Login:**
- Username: `admin`
- Password: `test`

Use this for:
- User and group management
- Deployment monitoring
- System configuration
- Database inspection

---

### 4. **REST API** (Programmatic access)
**Base URL:** http://localhost:8080/flowable-rest/

**Authentication:** Basic Auth
- Username: `rest-admin`
- Password: `test`

**Example API Calls:**
```bash
# Get process definitions
curl -u rest-admin:test http://localhost:8080/flowable-rest/service/repository/process-definitions

# Start a process instance
curl -u rest-admin:test -X POST \
  -H "Content-Type: application/json" \
  -d '{"processDefinitionKey":"myprocess"}' \
  http://localhost:8080/flowable-rest/service/runtime/process-instances

# Get all tasks
curl -u rest-admin:test http://localhost:8080/flowable-rest/service/runtime/tasks
```

---

### 5. **API Swagger Documentation**
**URL:** http://localhost:8080/flowable-rest/docs/

Interactive API documentation with authentication built-in.

---

## 📋 Step-by-Step Testing Guide

### Step 1: Access the Modeler
1. Open http://localhost:8080/flowable-modeler/
2. Login: `admin` / `test`
3. Click **Create new process** or **Create new form**

### Step 2: Design a Simple Process
1. Click **Create new process**
2. Give it a name (e.g., "LeaveRequest")
3. Drag and drop elements:
   - Start event
   - User task (e.g., "Submit Request")
   - Service task (e.g., "Process Request")
   - End event
4. Click **Save** then **Deploy**

### Step 3: Go to Task App
1. Open http://localhost:8080/flowable-task/
2. Login: `admin` / `test`
3. View your deployed process

### Step 4: Start a Process Instance
1. In Task App, find your process
2. Click **Start** button
3. Fill in any required form fields
4. Submit to create an instance

### Step 5: Complete Tasks
1. Go to **My Tasks** section
2. See tasks assigned to you
3. Click a task and fill the form
4. Click **Complete**

### Step 6: Test via Admin
1. Open http://localhost:8080/flowable-admin/
2. Login: `admin` / `test`
3. Check:
   - Deployments
   - Running process instances
   - Completed tasks
   - System status

---

## 🛠️ Docker Commands Reference

### View all running containers
```bash
docker compose ps
```

### View logs
```bash
docker compose logs -f flowable
```

### View database logs
```bash
docker compose logs -f postgres
```

### Stop all services (data persists)
```bash
docker compose down
```

### Stop and delete all data
```bash
docker compose down -v
```

### Access PostgreSQL database directly
```bash
docker compose exec postgres psql -U flowable -d flowable -c "SELECT * FROM act_ru_task;"
```

---

## 🔐 Default Credentials

| Application | Username | Password | Purpose |
|------------|----------|----------|---------|
| Web UI | admin | test | Access all web applications |
| REST API | rest-admin | test | API authentication |
| PostgreSQL | flowable | flowable | Database access |

---

## 📊 Application Architecture

```
┌─────────────────────────────────────┐
│   Flowable All-in-One Container     │
│   (Tomcat Embedded)                 │
├─────────────────────────────────────┤
│ ┌─ Task App      (port 8080)        │
│ ├─ Modeler App   (port 8080)        │
│ ├─ Admin App     (port 8080)        │
│ └─ REST API      (port 8080)        │
└─────────────────────────────────────┘
           │
           ↓ (JDBC)
    ┌─────────────────┐
    │  PostgreSQL     │
    │  (port 5432)    │
    │  Database       │
    └─────────────────┘
```

---

## ✅ Verification Checklist

- [ ] http://localhost:8080/flowable-task/ loads (shows login)
- [ ] http://localhost:8080/flowable-modeler/ loads (shows login)
- [ ] http://localhost:8080/flowable-admin/ loads (shows login)
- [ ] Can login with admin/test
- [ ] Database is connected (no errors in logs)
- [ ] Can create and deploy a process
- [ ] Can see running instances in Task app
- [ ] REST API responds to authenticated requests

---

## 🐛 Troubleshooting

### "Connection refused" or timeout
Wait 30-60 seconds. The application is still initializing.

### Login fails
Check credentials are exactly:
- Username: `admin` (NOT `rest-admin`)
- Password: `test`

### Process won't deploy
Check logs for errors:
```bash
docker compose logs flowable | tail -50
```

### Database connection error
```bash
docker compose logs postgres
```

### Need to reset everything
```bash
docker compose down -v
docker compose up -d
```

Wait ~60 seconds for startup.

---

## 📚 Next Steps

1. **Deploy your own processes** - Use source files or create in Modeler
2. **Create custom forms** - Design data collection forms in Modeler
3. **Set up email notifications** - Configure SMTP for process notifications
4. **Implement business logic** - Add Java delegates for custom processing
5. **Configure user groups** - Set up organizational hierarchy
6. **Integrate external systems** - Use REST API for third-party integration
7. **Monitor execution** - Use Admin app to track running processes
8. **Export/Import processes** - Share process definitions across environments

---

## 📞 Common Questions

**Q: How do I change the password?**
A: Currently using default credentials. For production, modify the docker-compose.yml environment variables and restart with `docker compose down -v && docker compose up -d`.

**Q: Can I access this from another machine?**
A: Yes, replace `localhost` with your Docker host IP address.

**Q: How do I deploy processes from files?**
A: Upload BPMN/DMN files through the Modeler UI or use REST API endpoints.

**Q: Is the data persistent?**
A: Yes, PostgreSQL data is stored in a Docker volume that persists across restarts.
