#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
docker compose --env-file .env.db -f docker-compose.db.yml up -d
cd backend && exec node src/server.js
