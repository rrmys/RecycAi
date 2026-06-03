import numpy as np
from tensorflow.keras.utils import load_img, img_to_array
from tensorflow.keras.models import load_model
from tensorflow.keras.preprocessing.image import ImageDataGenerator

datagen = ImageDataGenerator(rescale=1./255)

train_generator = datagen.flow_from_directory(
    'data/data/train',
    target_size=(224, 224),   # 128 yerine 224
    class_mode='categorical',
    batch_size=1,
    shuffle=False
)

try:
    model = load_model('waste_classifier_model.h5')
    print("Kayıtlı model başarıyla yüklendi. Tahminler hızlıca yapılacak.")
except Exception as e:
    print(f"HATA: Model yüklenemedi -> {e}")
    exit()

class_indices = train_generator.class_indices
classes = {v: k for k, v in class_indices.items()}

print("\nSınıflar:", classes)

def predict_image(img_path):

    img = load_img(img_path, target_size=(224, 224))

    img_array = img_to_array(img)

    img_array = img_array / 255.0

    img_array = np.expand_dims(img_array, axis=0)

    predictions = model.predict(img_array, verbose=0)

    predicted_index = np.argmax(predictions[0])

    predicted_class = classes[predicted_index]

    confidence = predictions[0][predicted_index] * 100

    print("\n--- Tahmin Sonucu ---")
    print(f"Resim yolu: {img_path}")
    print(f"Tahmin Edilen Sınıf: {predicted_class}")
    print(f"Güvenilirlik: %{confidence:.2f}")


image_paths = [
    "data/ornek_1.jpeg",
    "data/ornek_2.jpeg",
    "data/ornek_3.jpeg",
    "data/ornek_4.jpeg",
    "data/ornek_5.jpeg",
    "data/ornek_6.jpeg",
    "data/ornek_7.jpeg",
    "data/ornek_8.jpeg",
    "data/ornek_9.jpeg",
    "data/ornek_10.jpeg",
    "data/ornek_11.jpeg",
    "data/ornek_12.jpeg",
    "data/ornek_13.jpeg",
    "data/ornek_14.jpeg",
    "data/ornek_15.jpeg"
]

for img_path in image_paths:
    predict_image(img_path)