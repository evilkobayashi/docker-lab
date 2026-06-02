# docker-lab

**EN:** Flask REST API containerized with Docker, orchestrated with Docker Compose. Runs three services: API (Python/Flask), database (PostgreSQL), and reverse proxy (Nginx). Bash scripts automate common operations.

**PT:** API REST Flask containerizada com Docker, orquestrada via Docker Compose. Executa três serviços: API (Python/Flask), banco de dados (PostgreSQL) e proxy reverso (Nginx). Scripts Bash automatizam operações comuns.

## Architecture / Arquitetura

```
Client → Nginx :8080 → Flask API :5000 → PostgreSQL :5432
```

## Prerequisites / Pré-requisitos

- Docker Desktop 24+
- Docker Compose v2+

## Setup / Configuração

```bash
cp .env.example .env
# Edit .env to change credentials if needed
```

## How to run / Como executar

```bash
bash scripts/start.sh
```

API: http://localhost:8080
Health: http://localhost:8080/health

## Commands / Comandos

| Command | Description |
|---------|-------------|
| `bash scripts/start.sh` | Build and start all services |
| `bash scripts/stop.sh`  | Stop all services |
| `bash scripts/logs.sh [service]` | Stream logs (default: api) |

## Services / Serviços

| Service | Port | Description |
|---------|------|-------------|
| nginx   | 8080 | Reverse proxy |
| api     | 5000 | Flask REST API |
| db      | 5432 | PostgreSQL 16 |

## What you'll learn / O que você aprende

- Docker multi-stage builds and layer caching
- Docker Compose service networking and health checks
- Nginx as reverse proxy for containerized apps
- Volume persistence for stateful services
- Bash scripting for DevOps automation
