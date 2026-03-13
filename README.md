# TP 4 : CI/CD Docker Compose & Swarm

Projet microservices (FastAPI, Nginx, PostgreSQL) avec pipeline CI/CD et orchestration Swarm.

## 🏗 Architecture
```mermaid
graph TD
    User --> Front[Nginx] --> API[FastAPI] --> DB[(PostgreSQL)]
    DB --- Secret[Docker Secret]
```

## 🚀 Getting Started
**Prérequis :** Docker & Make.

1. **Lancer :** `make up`
2. **Statut :** `make ps`
3. **API :** `http://localhost:8000` | **Front :** `http://localhost:8081`

## 🛠 Commandes clés
- `make logs` : Logs temps réel.
- `make down` : Arrêter la stack.
- `make test-api` / `make test-front` : Tests unitaires.
- `make scan` : Scan vulnérabilités (Trivy).

## 🚢 Déploiement & Swarm
- `make registry-start` : Registre local (port 5001).
- `make publish` : Pousser les images.
- `make swarm-init` / `swarm-deploy` : Déployer sur Swarm.
- `make swarm-down` : Supprimer la stack.

## 🔐 Secrets
Le mot de passe DB est injecté via **Docker Secrets** (`/run/secrets/db_password`).

