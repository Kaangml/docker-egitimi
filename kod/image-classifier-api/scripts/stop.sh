#!/usr/bin/env bash
# Container'ı durdurur ve kaldırır
# Kullanım: ./scripts/stop.sh

cd "$(dirname "$0")/.."

docker compose down
