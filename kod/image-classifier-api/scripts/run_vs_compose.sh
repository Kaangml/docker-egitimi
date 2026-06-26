#!/usr/bin/env bash
# ============================================================
# docker run  vs  docker compose — Fark Demosu
# Kullanım: ./scripts/run_vs_compose.sh
# ============================================================

cd "$(dirname "$0")/.."

IMAGE="image-classifier:latest"

# Image yoksa önce build et
if ! docker image inspect "$IMAGE" &>/dev/null; then
  echo ">>> Image bulunamadı, build ediliyor..."
  docker build -t "$IMAGE" .
fi

# ────────────────────────────────────────────────────────────
# BÖLÜM 1 — docker run: elle, tek seferlik
# ────────────────────────────────────────────────────────────

echo ""
echo "════════════════════════════════════════"
echo "  YÖNTEM 1: docker run"
echo "════════════════════════════════════════"
echo ""

docker run -d \
  -p 8000:8000 \
  --name classifier \
  "$IMAGE"

echo ""
echo ">>> Son 10 log satırı:"
sleep 2
docker logs --tail=10 classifier

echo ""
echo ">>> docker ps       (docker run'ı görür ✓)"
docker ps

echo ""
echo ">>> docker compose ps  (görmez ✗ — compose başlatmadı)"
docker compose ps

echo ""
echo ">>> Temizlik — elle yapmak zorundasın:"
docker stop classifier
docker rm classifier

echo ""
echo "SONUÇ: Her şeyi sen yazdın, her şeyi sen sildin."
echo "       Birden fazla container, port, volume olsa ne olurdu?"

sleep 2

# ────────────────────────────────────────────────────────────
# BÖLÜM 2 — docker compose: tanımlı, tekrar üretilebilir
# ────────────────────────────────────────────────────────────

echo ""
echo "════════════════════════════════════════"
echo "  YÖNTEM 2: docker compose"
echo "════════════════════════════════════════"
echo ""

docker compose up -d

echo ""
echo ">>> Son 10 log satırı:"
sleep 2
docker compose logs --tail=10

echo ""
echo ">>> docker ps          (görür ✓)"
docker ps

echo ""
echo ">>> docker compose ps  (görür ✓ — compose başlattı)"
docker compose ps

echo ""
echo ">>> Temizlik — tek komut:"
docker compose down

echo ""
echo "SONUÇ: docker-compose.yml dosyası her şeyi tanımlıyor."
echo "       Port, volume, env, healthcheck — hepsi versiyonlanmış."
echo "       Ekip arkadaşın da aynı dosyayı çalıştırır, aynı ortamı alır."
