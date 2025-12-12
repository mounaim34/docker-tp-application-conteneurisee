#!/bin/bash
set -e
docker compose config
docker compose build
<<<<<<< HEAD
docker scan api || true
=======
>>>>>>> 600d60b (TP Docker : API FastAPI + PostgreSQL + Front Nginx)
docker compose up -d
