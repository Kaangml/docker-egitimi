# --- Aşama 1: Temel imaj ---
FROM python:3.11-slim

WORKDIR /app

# Sistem paketleri (Pillow için gerekli)
RUN apt-get update && apt-get install -y --no-install-recommends \
    libglib2.0-0 \
    libgl1 \
    && rm -rf /var/lib/apt/lists/*

# --- Önce bağımlılıkları kopyala (Docker layer cache optimizasyonu) ---
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# --- Model ağırlıklarını build sırasında indir ---
# Böylece konteyner her ayağa kalktığında indirmek zorunda kalmayız
RUN python -c "\
from tensorflow.keras.applications import MobileNetV2; \
MobileNetV2(weights='imagenet'); \
print('Model ağırlıkları indirildi.')"

# --- Uygulama kodunu kopyala ---
COPY app/ app/

EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
