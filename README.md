<div align="center">

# 🐳 DevOps Starter Kit

### Containerized Flask API with CI/CD Pipeline

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Jenkins](https://img.shields.io/badge/Jenkins-D24939?style=for-the-badge&logo=jenkins&logoColor=white)
![Python](https://img.shields.io/badge/Python_3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-000000?style=for-the-badge&logo=flask&logoColor=white)
![CI/CD](https://img.shields.io/badge/CI%2FCD-Pipeline-brightgreen?style=for-the-badge)

> A production-ready Flask API containerized with Docker and automated through a Jenkins CI/CD pipeline — built to demonstrate real-world DevOps practices.

</div>

---

## Architecture

```
 Developer Push
      │
      ▼
 ┌─────────────┐     ┌──────────────────────────────────────┐
 │   GitHub    │────▶│            Jenkins Pipeline          │
 └─────────────┘     │  ┌──────────┐  ┌──────┐  ┌───────┐ │
                     │  │ Checkout │─▶│Build │─▶│ Test  │ │
                     │  └──────────┘  └──────┘  └───┬───┘ │
                     └──────────────────────────────┼──────┘
                                                    │
                                                    ▼
                                         ┌─────────────────┐
                                         │  Docker Compose  │
                                         │  ┌────────────┐  │
                                         │  │ Flask App  │  │
                                         │  │  :5000     │  │
                                         │  └────────────┘  │
                                         └─────────────────┘
```

---

## Tech Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| App | Python + Flask | REST API |
| Server | Gunicorn | Production WSGI server |
| Container | Docker | Environment isolation |
| Orchestration | Docker Compose | Multi-service management |
| CI/CD | Jenkins | Automated build, test & deploy |

---

## Run in 2 Commands

```bash
# Clone the repo
git clone https://github.com/your-username/devops-starter-kit.git
cd devops-starter-kit

# Build and run with Docker Compose
docker compose up --build
```

App is live at → `http://localhost:5000`

---

## API Endpoints

| Endpoint | Method | Response |
|----------|--------|----------|
| `/` | GET | App info + container metadata |
| `/health` | GET | Health check status |

**Sample response from `/`**
```json
{
  "message": "Hello from Docker!",
  "containerized": true,
  "host": "a3f9c1d02b44",
  "python": "3.12.0",
  "timestamp": "2025-03-28T10:45:00Z"
}
```

---

## CI/CD Pipeline Stages

```
Checkout  →  Build Image  →  Test (health check)  →  Deploy
```

Jenkins automatically triggers on every push, builds the Docker image, runs a container health check test, and deploys using Docker Compose — zero manual steps.

---

## What This Demonstrates

- Writing an optimized `Dockerfile` with layer caching
- Using `docker-compose.yml` for service orchestration and health checks
- Building a multi-stage Jenkins pipeline (Checkout → Build → Test → Deploy)
- Running automated container tests inside the pipeline
- Production deployment with Gunicorn instead of Flask's dev server

---

## Project Structure

```
devops-starter-kit/
├── app/
│   ├── app.py              # Flask application
│   └── requirements.txt    # Python dependencies
├── Dockerfile              # Container build instructions
├── docker-compose.yml      # Service orchestration
├── Jenkinsfile             # CI/CD pipeline definition
└── README.md
```

---

<div align="center">
  <sub>Built by Mayank Mewari · <a href="https://www.linkedin.com/in/mayank-mewari/">LinkedIn</a></sub>
</div>
