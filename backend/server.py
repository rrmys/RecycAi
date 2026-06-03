import io
import numpy as np
import tensorflow as tf
from fastapi import FastAPI, File, UploadFile
from fastapi.responses import JSONResponse
from PIL import Image

app = FastAPI()

try:
    model = tf.keras.models.load_model('waste_classifier_model.h5')
    print("🚀 Yapay zeka modeli başarıyla yüklendi! İstekler alınabilir.")
except Exception as e:
    print(f"❌ HATA: Model yüklenemedi. Dosya adını ve konumunu kontrol edin. Detay: {e}")
    exit()

CLASSES = {
    0: "glass",
    1: "metal",
    2: "organic",
    3: "paper",
    4: "plastic",
    5: "trash"
}

RECYCLE_INFOS = {
    "glass": "Cam şişe ve kavanozlar sonsuz kez geri dönüştürülebilir. Lütfen YEŞİL/CAM kumbarasına atın.",
    "plastic": "Plastik atıklar doğada yüzlerce yıl yok olmaz. Lütfen MAVİ geri dönüşüm kutusuna atın.",
    "organic": "Organik/Evsel atıklar geri dönüştürülemez ancak kompost yapılabilir. Standart çöp kutusuna atabilirsiniz.",
    "metal": "Metal atıklar sonsuz kez geri dönüştürülebilir. Lütfen GRİ/METAL geri dönüşüm kutusuna bırakın.",
    "paper": "Kağıt atıkların geri dönüşümü ağaçları korur. Lütfen temiz ve kuru şekilde KAĞIT kutusuna atın.",
    "trash": "Bu atık türü geri dönüştürülebilir kategoride değil. Lütfen GENEL ÇÖP kutusuna yollayın."
}


def predict_waste_image(image_bytes):
    img = Image.open(io.BytesIO(image_bytes)).convert('RGB')

    img = img.resize((224, 224))

    img_array = np.array(img, dtype=np.float32)

    img_array = img_array / 255.0

    img_array = np.expand_dims(img_array, axis=0)

    predictions = model.predict(img_array, verbose=0)
    predicted_index = np.argmax(predictions[0])

    predicted_class = CLASSES.get(predicted_index, "unknown")
    confidence = float(predictions[0][predicted_index])

    recycle_info = RECYCLE_INFOS.get(predicted_class, "Lütfen uygun atık kutusuna bırakınız.")

    return predicted_class, confidence, recycle_info


@app.post("/predict")
async def predict(file: UploadFile = File(...)):
    try:
        image_bytes = await file.read()

        predicted_class, confidence, recycle_info = predict_waste_image(image_bytes)

        return JSONResponse(content={
            "status": "success",
            "class": predicted_class,
            "confidence": confidence,
            "recycle_info": recycle_info
        }, status_code=200)

    except Exception as e:
        return JSONResponse(content={
            "status": "error",
            "message": str(e)
        }, status_code=500)


if __name__ == "__main__":
    import uvicorn

    uvicorn.run(app, host="0.0.0.0", port=8000)