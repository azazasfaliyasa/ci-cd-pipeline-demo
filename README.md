# CI/CD Pipeline for Go Application (Docker + GitHub Actions)

## Overview
This project demonstrates a complete CI/CD pipeline for a containerized Go application using GitHub Actions and Docker Hub.

The pipeline automatically:
- Builds Go application
- Runs Docker build
- Pushes Docker image to Docker Hub

---

## Tech Stack
- Go (Gin Framework)
- Docker
- GitHub Actions
- Docker Hub

---

## Architecture

GitHub Push → GitHub Actions → Build Go App → Docker Build → Push to Docker Hub

---

## API Endpoints

- `GET /` → Root endpoint
- `GET /health` → Health check

Example response:
```json
{
  "status": "healthy"
}
```

---

## CI/CD Pipeline

Triggered on every push to `main` branch:
- Checkout repository
- Setup Go environment
- Build Go application
- Build Docker image
- Push image to Docker Hub

---

## Docker Image

Example:
```
docker pull USERNAME_DOCKERHUB/ci-cd-pipeline-demo:latest
```

Run:
```
docker run -p 8080:8080 USERNAME_DOCKERHUB/ci-cd-pipeline-demo:latest
```

---

## Setup Instructions

### 1. Clone Repository
```
git clone https://github.com/USERNAME/ci-cd-pipeline-demo.git
cd ci-cd-pipeline-demo
```

### 2. Run Locally
```
cd app
go run main.go
```

---

## GitHub Secrets Required

- DOCKER_USERNAME
- DOCKER_PASSWORD (Docker Hub Access Token)

---

## CI/CD Workflow

- Every push to `main` triggers pipeline
- Docker image is built automatically
- Image is pushed to Docker Hub registry

---

## Author
DevOps Portfolio Project
