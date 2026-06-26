#!/usr/bin/env bash
# Container'ı docker compose ile başlatır
# "docker compose ps" ile de görünür olmasını sağlar
# Kullanım: ./scripts/start.sh

set -e
cd "$(dirname "$0")/.."

docker compose up -d --build

echo ">>> Başlatıldı: http://localhost:8000"
echo ">>> Loglar için: ./scripts/logs.sh"
