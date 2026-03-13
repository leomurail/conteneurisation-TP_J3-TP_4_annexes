# Rapports

## Architecture de la stack
Frontend (Nginx) -> API (FastAPI) -> Database (PostgreSQL).

## Taille des images avant/après multi-stage
L'utilisation de Dockerfiles multi-stage (ex: python `slim` + copy du `.whl`) permet de réduire considérablement la taille des images en omettant les dépendances de build.
Image simple vs multi-stage: l'image finale API pèse ~150MB au lieu de ~500MB si tous les outils (Poetry, gcc) y étaient conservés.

## Résultats des scans de vulnérabilités
Générés via `make scan` avec Trivy. Les résultats se trouveront dans `todo-api-trivy.txt`.

## Procédure de mise en production
1. Validation CI (`make test-api`, `make scan`).
2. Build et Tag des images.
3. Push sur le registre (`make publish`).
4. Déploiement Swarm (`make swarm-deploy`).
