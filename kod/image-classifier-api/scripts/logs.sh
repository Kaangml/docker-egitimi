#!/usr/bin/env bash
# Container loglarını canlı izler
# Kullanım: ./scripts/logs.sh [satır-sayısı]
# Örnek:    ./scripts/logs.sh 50

TAIL="${1:-50}"

cd "$(dirname "$0")/.."

docker compose logs -f --tail="$TAIL"
