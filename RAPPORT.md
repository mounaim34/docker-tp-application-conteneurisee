# Rapport – Application conteneurisée (API + DB + Front)

## Architecture
<<<<<<< HEAD
- **db** : PostgreSQL (init automatique via `db/init.sql`, persistance via volume `pgdata`)
- **api** : FastAPI (routes `/status` et `/items`, accès DB via variables d’environnement)
- **front** : Nginx (site statique, reverse proxy `/api` vers l’API)

## Interactions
Le navigateur charge `front` (port 8080). Les appels JS vers `/api/items` sont proxyfiés par Nginx vers le service `api`, qui lit les données dans `db`.

## Commandes clés
- Build + run : `docker compose up --build`
- Déploiement : `./deploy.sh`
- Vérification : `docker compose ps`, `docker compose logs -f`

## Bonnes pratiques
- Images légères (alpine/slim)
- Variables externalisées via `.env`
- Healthchecks (db/api)
- Utilisateur non-root dans l’API
- Volume pour persistance DB
- Reverse proxy Nginx

## Difficultés / améliorations
- Ajouter CI/CD (GitHub Actions) : build, tests, scan, push registry
- Signature d’images (Docker Content Trust / cosign)
- Sécurisation avancée (drop capabilities, fs read-only)
=======
- **db** : PostgreSQL + init automatique via `db/init.sql` + volume `pgdata`
- **api** : FastAPI (`/status`, `/items`) + variables denvironnement
- **front** : Nginx statique + reverse proxy `/api/` vers `api:8000`

## Commandes clés
- `docker compose up --build`
- `docker compose ps`
- `docker compose logs -f`

## Bonnes pratiques
- Images légères (alpine/slim)
- Dockerfile API multi-étapes
- Exécution non-root (api)
- Variables externalisées (.env)
- Healthchecks (db/api)
- Volume DB

## Difficultés / améliorations
- CI/CD (GitHub Actions)
- signature / scan dimages
- hardening (cap drop, fs read-only)
>>>>>>> 600d60b (TP Docker : API FastAPI + PostgreSQL + Front Nginx)
