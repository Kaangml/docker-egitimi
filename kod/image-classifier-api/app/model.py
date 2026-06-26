import numpy as np
from PIL import Image
import tensorflow as tf
from tensorflow.keras.applications import MobileNetV2
from tensorflow.keras.applications.mobilenet_v2 import preprocess_input, decode_predictions

# Model ilk istek geldiğinde bir kere yüklenir (singleton pattern)
_model = None


def _get_model():
    global _model
    if _model is None:
        print("Model yükleniyor... (ilk istek, biraz bekleyin)")
        _model = MobileNetV2(weights="imagenet")
        print("Model hazır.")
    return _model


def predict_image(image: Image.Image, top_k: int = 3) -> list:
    model = _get_model()

    img = image.convert("RGB").resize((224, 224))
    arr = np.array(img, dtype=np.float32)
    arr = np.expand_dims(arr, axis=0)
    arr = preprocess_input(arr)

    preds = model.predict(arr, verbose=0)
    decoded = decode_predictions(preds, top=top_k)[0]

    return [
        {
            "sinif": label.replace("_", " ").title(),
            "guven_yuzdesi": round(float(score) * 100, 2),
        }
        for _, label, score in decoded
    ]
