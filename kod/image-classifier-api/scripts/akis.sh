#!/usr/bin/env bash
# ============================================================
# LIVE DEMO AKIŞ — Docker Eğitimi (Ders 2)
# Referans: adım adım terminalde çalıştır
# ============================================================

# ────────────────────────────────────────────────────────────
# FAZ 1 — HAZIRLIK: Proje yapısını tanıt
# ────────────────────────────────────────────────────────────
cd "$(dirname "$0")/.."

echo ">>> Proje yapısı:"
ls -la

echo ">>> Dockerfile:"
cat Dockerfile

# ────────────────────────────────────────────────────────────
# FAZ 2 — BUILD: Image oluştur
# ────────────────────────────────────────────────────────────

# İlk build ~15-20 dk sürer (TF indirme) — önceden yapılmış olsun
# Sonraki buildler ~30 sn (layer cache)
docker build -t image-classifier:v1 .

# Oluşan image'ı göster
docker images image-classifier

# ────────────────────────────────────────────────────────────
# FAZ 3 — RUN: Container başlat
# ────────────────────────────────────────────────────────────

docker run -d \
  -p 8000:8000 \
  --name classifier \
  image-classifier:v1

# "Uvicorn running on http://0.0.0.0:8000" çıktısını bekle
docker logs -f classifier
# Ctrl+C ile çık

# ────────────────────────────────────────────────────────────
# FAZ 4 — KONTEYNER DURUMU: Ne çalışıyor, nasıl çalışıyor?
# ────────────────────────────────────────────────────────────

# Çalışan containerları listele
docker ps

# Tüm containerlar — durmuş olanlar dahil
docker ps -a

# NOT: "docker compose ps" classifier'ı GÖSTERMEZ!
# Çünkü bu container "docker run" ile başlatıldı, "docker compose up" ile değil.
# Compose yalnızca kendi başlattığı (label'lı) containerları listeler.
# docker run  →  docker ps        (görünür)
# docker run  →  docker compose ps (görünmez — compose'un bilgisi yok)

# Canlı CPU / RAM kullanımı (Ctrl+C ile çık)
docker stats classifier

# Container içine gir — dosyaları bak
docker exec -it classifier bash
#   içeride: ls /app   →  app/ dizinini gör
#   içeride: python --version
#   içeride: exit

# Container'ın tam metadata'sı (IP, portlar, mount'lar)
docker inspect classifier

# ────────────────────────────────────────────────────────────
# FAZ 5 — TEST: API'yi dene
# ────────────────────────────────────────────────────────────

# Tarayıcıda aç:
#   http://localhost:8000         → ana sayfa
#   http://localhost:8000/health  → sağlık kontrolü
#   http://localhost:8000/docs    → Swagger UI

curl http://localhost:8000/health

curl -X POST http://localhost:8000/predict \
  -F "file=@/tmp/kedi.jpg"

# ────────────────────────────────────────────────────────────
# FAZ 6 — KRİZ: Trafik arttı, ne yapacağız?
# ────────────────────────────────────────────────────────────

# Elle 3 container — sorunlu yöntem
docker run -d -p 8001:8000 image-classifier:v1
docker run -d -p 8002:8000 image-classifier:v1
docker run -d -p 8003:8000 image-classifier:v1

docker ps   # 4 container görünür — ama kim yönetecek?

# Temizle
docker stop $(docker ps -q)
docker rm $(docker ps -aq)

# ────────────────────────────────────────────────────────────
# FAZ 7 — COMPOSE: Doğru yöntem
# ────────────────────────────────────────────────────────────

# docker-compose.yml'de artık "version:" satırı YOK — Compose v2'de kaldırıldı
docker compose up --scale api=3 -d

# Compose ps: YALNIZCA compose'un başlattıklarını gösterir
docker compose ps

# Tüm containerlar (compose + elle başlatılanlar)
docker ps

docker compose logs -f

# Kapat — compose'un başlattıklarını durdurur
docker compose down
