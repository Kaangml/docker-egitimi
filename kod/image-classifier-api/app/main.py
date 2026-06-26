from fastapi import FastAPI, UploadFile, File, HTTPException
from fastapi.responses import HTMLResponse
import io
from PIL import Image
from app.model import predict_image

app = FastAPI(
    title="Görüntü Sınıflandırma API",
    description="MobileNetV2 ile ImageNet üzerinde görüntü sınıflandırma (1000 sınıf)",
    version="1.0.0",
)


@app.get("/", response_class=HTMLResponse, include_in_schema=False)
async def root():
    return """
    <!DOCTYPE html>
    <html>
    <head>
      <title>Görüntü Sınıflandırma</title>
      <style>
        body { font-family: sans-serif; max-width: 600px; margin: 80px auto; text-align: center; background: #0d1117; color: #c9d1d9; }
        h1 { color: #58a6ff; }
        a button { background: #1f6feb; color: white; border: none; padding: 14px 28px; border-radius: 8px; font-size: 16px; cursor: pointer; margin-top: 20px; }
        p { color: #8b949e; }
      </style>
    </head>
    <body>
      <h1>Görüntü Sınıflandırma API</h1>
      <p>MobileNetV2 modeli hazır. Bir resim yükleyin, model ne olduğunu söylesin.</p>
      <a href="/docs"><button>Swagger UI'ı Aç</button></a>
    </body>
    </html>
    """


@app.post("/predict", summary="Görüntü yükle ve sınıflandır")
async def predict(
    file: UploadFile = File(..., description="JPG veya PNG resim dosyası")
):
    if not file.content_type or not file.content_type.startswith("image/"):
        raise HTTPException(status_code=400, detail="Sadece resim dosyası kabul edilir (image/*).")

    contents = await file.read()
    try:
        image = Image.open(io.BytesIO(contents))
    except Exception:
        raise HTTPException(status_code=400, detail="Geçersiz resim dosyası.")

    tahminler = predict_image(image)
    return {
        "dosya": file.filename,
        "tahminler": tahminler,
    }


@app.get("/health", summary="Servis sağlık kontrolü")
async def health():
    return {"durum": "çalışıyor"}
