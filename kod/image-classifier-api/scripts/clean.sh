#!/usr/bin/env bash
# Tüm container, image ve build cache'ini temizler
# Kullanım: ./scripts/clean.sh

NAME="classifier"
IMAGE="image-classifier:v1"

# Container'ı durdur ve kaldır
if docker ps -a --format '{{.Names}}' | grep -q "^${NAME}$"; then
  docker rm -f "$NAME"
  echo ">>> Container kaldırıldı: $NAME"
fi

# Image'ı sil
if docker image inspect "$IMAGE" &>/dev/null; then
  docker rmi "$IMAGE"
  echo ">>> Image silindi: $IMAGE"
fi

# Build cache temizle
docker builder prune -f
echo ">>> Build cache temizlendi."
