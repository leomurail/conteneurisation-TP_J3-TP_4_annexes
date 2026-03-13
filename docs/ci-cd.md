# Pipeline CI/CD

## Outils
GitHub Actions ou GitLab CI imaginé.

## Étapes
1. **Lint & Test** : Exécution de `pytest` et `npm test` dans l'image de build éphémère.
2. **Build** : Construction des images Docker multi-stage.
3. **Scan Sécurité** : Exécution de Trivy sur l'image pour générer le SBOM et bloquer le pipeline en cas de vulnérabilité critique.
4. **Publish** : Tag (ex: `staging`, `prod` ou `$COMMIT_SHA`) et push sur le registre (Docker Hub ou Registry Privé).
5. **Déploiement** : Promotion des images vers Swarm (`docker service update --image ...`).

## Gestion des secrets
En CI/CD, les secrets (comme `db_password`) sont stockés de manière sécurisée (Vault, GitHub Secrets).
Au moment du déploiement:
- Le CI injecte le secret sous forme de fichier temporaire ou directement via une commande CLI (`echo $SEC_DB | docker secret create ...`).
- L'application lit `POSTGRES_PASSWORD_FILE` à l'exécution.
