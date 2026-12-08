# Daily Tasks & DevOps Lab

A Flask task manager and a collection of practical infrastructure exercises. The repository brings together a Python web application, containerisation, automated tests, monitoring instrumentation and early infrastructure-as-code / configuration-management work.

**Live preview:** https://daily-tasks-six-rouge.vercel.app  
**Source:** https://github.com/johannafoolchand/formation-devops-training

![Python](https://img.shields.io/badge/Python-3.11%2B-9B7EDB?style=flat-square&logo=python&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-Web%20app-C58BEA?style=flat-square&logo=flask&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-9B7EDB?style=flat-square&logo=docker&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-C58BEA?style=flat-square&logo=postgresql&logoColor=white)
[![Tests](https://github.com/johannafoolchand/formation-devops-training/actions/workflows/tests.yml/badge.svg?branch=main)](https://github.com/johannafoolchand/formation-devops-training/actions/workflows/tests.yml)

> **Demo note:** the hosted preview is for evaluation. Its temporary storage may reset. Do not enter personal or sensitive information. For local use, run the application with Docker Compose and PostgreSQL.

## 1. Flask application

The application demonstrates a containerised Python web app with persistent database configuration and an automated test suite.

| Area | Implementation |
| --- | --- |
| Backend | Flask and SQLAlchemy |
| Database | PostgreSQL with Docker Compose; SQLite for tests |
| Containers | Dockerfile and Compose |
| Tests | Pytest and GitHub Actions |
| Observability | Prometheus metrics at `/metrics` |

### Features

- Create and delete tasks
- Validate submitted task data
- Store application data in PostgreSQL
- Use SQLite for isolated automated tests
- Expose application metrics for Prometheus
- Run automated tests on Python 3.11 and 3.12

### Architecture

```mermaid
flowchart TD
    U[Browser] -->|HTTP| F[Flask application]
    F --> V[Input validation]
    V --> O[SQLAlchemy ORM]
    O --> DB[(PostgreSQL)]
    P[Prometheus] -->|scrape| M[/metrics endpoint/]
    F --> M
```

### Run with Docker Compose

Requirements: Docker Engine or Docker Desktop with the Compose plugin.

```bash
cp .env.example .env
# Edit .env and set unique values for SECRET_KEY and POSTGRES_PASSWORD
docker compose up --build -d
```

Open http://localhost:5000. Metrics are available at http://localhost:5000/metrics.

Stop the services:

```bash
docker compose down
```

The PostgreSQL data is stored in a named volume. To remove the data as well, use `docker compose down -v`.

### Run locally

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
python main.py
```

Run tests:

```bash
python -m pytest -q
```

## 2. Infrastructure exercises

The repository also contains early-stage infrastructure exercises:

| Path | Purpose | Status |
| --- | --- | --- |
| `terraform-outscale/` | Terraform resources for an Outscale environment (instance, key pair, security group, variables and outputs) | Exercise; validate and complete before production use |
| `playbook.yml` and `inventory.ini` | Ansible configuration-management exercise for a Flask host | Needs cleanup and environment-specific paths before reuse |
| `ovh/` | Python script for OVH DNS updates | Review configuration and credentials before execution |

These folders are learning labs, not a claim of a production-ready cloud deployment. Do not run infrastructure changes without reviewing provider credentials, network rules, variables, costs and the target environment.

## 3. Security and configuration

- Copy `.env.example` to `.env` for local development.
- Use unique secrets and passwords; never commit real credentials.
- Keep provider API keys outside the repository.
- Review Terraform plans before applying changes.
- Restrict network ingress to the minimum required.

## 4. Repository structure

```text
.
├── .github/workflows/
├── main.py
├── tests/
├── templates/
├── static/
├── Dockerfile
├── docker-compose.yml
├── requirements.txt
├── terraform-outscale/
├── playbook.yml
├── inventory.ini
└── ovh/
```

## What this repository demonstrates

Python, Flask, SQLAlchemy, PostgreSQL, Docker, Docker Compose, automated testing, GitHub Actions, Prometheus instrumentation, and introductory Terraform / Ansible / OVH automation exercises.


## Infrastructure lab

The [Outscale Terraform lab](terraform-outscale/README.md) provisions a parameterized VM with restricted SSH ingress. The [Ansible deployment lab](ansible/README.md) configures an existing Debian/Ubuntu host and runs the Flask app with Gunicorn under systemd. Infrastructure checks run in GitHub Actions.

**Safety:** no cloud resources are created by CI. Review Terraform plans and target inventories before applying changes.
