# Görüntü Sınıflandırma API

MobileNetV2 (ImageNet) modeli ile çalışan bir FastAPI servisi. Docker ile paketlenmiş, AWS ECS'e deploy edilebilir.

## Lokal Çalıştırma

```bash
# Image inşa et
docker build -t image-classifier:v1 .

# Çalıştır
docker run -d -p 8000:8000 --name classifier image-classifier:v1

# Log takibi
docker logs -f classifier
```

Tarayıcıda aç: http://localhost:8000

## API Kullanımı

```bash
# Curl ile test
curl -X POST http://localhost:8000/predict \
  -F "file=@resim.jpg"

# Swagger UI
http://localhost:8000/docs
```

## Stack

- FastAPI + Uvicorn
- TensorFlow CPU (MobileNetV2, ImageNet ağırlıkları)
- Python 3.11 Slim
