import tensorflow as tf

print("1. Kayıtlı model yükleniyor...")
model = tf.keras.models.load_model('waste_classifier_model.h5')

print("2. TFLite Dönüştürücü hazırlanıyor...")
converter = tf.lite.TFLiteConverter.from_keras_model(model)

converter.optimizations = [tf.lite.Optimize.DEFAULT]

print("3. Model dönüştürülüyor (Bu işlem biraz sürebilir)...")
tflite_model = converter.convert()

print("4. .tflite dosyası kaydediliyor...")
with open('waste_model.tflite', 'wb') as f:
    f.write(tflite_model)

print("Tebrikler! 'waste_model.tflite' başarıyla oluşturuldu.")