from tensorflow.keras.preprocessing.image import ImageDataGenerator
from tensorflow.keras.models import save_model
from tensorflow.keras.layers import Dense, Dropout
import matplotlib.pyplot as plt
from tensorflow.keras.callbacks import EarlyStopping, ModelCheckpoint
from tensorflow.keras.applications import MobileNetV2
from tensorflow.keras.layers import GlobalAveragePooling2D
from tensorflow.keras.models import Model
from tensorflow.keras import Input
from sklearn.metrics import classification_report, confusion_matrix
import seaborn as sns
import albumentations as A
import tensorflow as tf
import numpy as np

def custom_albumentations_filter(img):
    img = (img * 255).astype(np.uint8) if img.max() <= 1.0 else img.astype(np.uint8)

    transform = A.Compose([
        A.RandomBrightnessContrast(brightness_limit=0.3, contrast_limit=0.3, p=0.7),

        A.RandomShadow(num_shadows_lower=1, num_shadows_upper=2, shadow_dimension=5, p=0.4),

        A.RandomSunFlare(flare_roi=(0.1, 0.1, 0.9, 0.9), angle_lower=0, angle_upper=360,
                         num_flare_circles_lower=1, num_flare_circles_upper=2, src_radius=100, p=0.3)
    ])

    augmented = transform(image=img)
    augmented_img = augmented['image']

    return augmented_img.astype(np.float32)


train_datagen = ImageDataGenerator(
    rescale=1./255,
    rotation_range=20,
    width_shift_range=0.1,
    height_shift_range=0.1,
    zoom_range=0.2,
    horizontal_flip=True,
    preprocessing_function=custom_albumentations_filter
)

test_val_datagen = ImageDataGenerator(
    rescale=1./255
)

train_generator = train_datagen.flow_from_directory(
    'data/data/train',
    target_size=(224, 224),
    batch_size=32,
    class_mode='categorical'
)

val_generator = test_val_datagen.flow_from_directory(
    'data/data/val',
    target_size=(224, 224),
    batch_size=32,
    class_mode='categorical'
)

test_generator = test_val_datagen.flow_from_directory(
    'data/data/test',
    target_size=(224, 224),
    batch_size=32,
    class_mode='categorical',
    shuffle=False
)


NUM_CLASSES = len(train_generator.class_indices)

print("\n--- Veri Bilgisi ---")
print("Tespit Edilen Sınıf Sayısı:", NUM_CLASSES)
print("Sınıf İsimleri:", train_generator.class_indices)


print("\n--- Model Özeti ---")


base_model = MobileNetV2(
    weights='imagenet',
    include_top=False,
    input_shape=(224, 224, 3)
)

base_model.trainable = True
for layer in base_model.layers[:-10]:
    layer.trainable = False

inputs = Input(shape=(224, 224, 3))

x = base_model(inputs, training=False)

x = GlobalAveragePooling2D()(x)

x = Dense(128, activation='relu', kernel_regularizer=tf.keras.regularizers.l2(0.001))(x)

x = Dropout(0.5)(x)

outputs = Dense(NUM_CLASSES, activation='softmax')(x)

model = Model(inputs, outputs)

model.compile(
    optimizer=tf.keras.optimizers.Adam(learning_rate=1e-4),
    loss='categorical_crossentropy',
    metrics=['accuracy']
)

model.summary()


print("\n--- Model Eğitimi Başlıyor ---")

early_stop = EarlyStopping(
    monitor='val_loss',
    patience=3,
    restore_best_weights=True,
    verbose=1
)

checkpoint = ModelCheckpoint(
    'en_iyi_waste_model.keras',
    monitor='val_loss',
    save_best_only=True,
    verbose=1
)
history = model.fit(
    train_generator,
    validation_data=val_generator,
    epochs=20,
    callbacks=[early_stop, checkpoint]
)


print("\n--- Test Performansı ---")

test_loss, test_acc = model.evaluate(test_generator)

print(f"Test Loss: {test_loss:.4f}")
print(f"Test Accuracy: %{test_acc * 100:.2f}")


save_model(model, 'waste_classifier_model.h5')

print("\nModel başarıyla kaydedildi: waste_classifier_model.h5")


plt.figure(figsize=(8,5))

plt.plot(history.history['accuracy'], label='Eğitim Başarımı')
plt.plot(history.history['val_accuracy'], label='Validation Başarımı')

plt.title("Model Accuracy")
plt.xlabel("Epoch")
plt.ylabel("Accuracy")

plt.legend()
plt.grid()

plt.show()


plt.figure(figsize=(8,5))

plt.plot(history.history['loss'], label='Eğitim Loss')
plt.plot(history.history['val_loss'], label='Validation Loss')

plt.title("Model Loss")
plt.xlabel("Epoch")
plt.ylabel("Loss")

plt.legend()
plt.grid()

plt.show()

print("\n--- Tahminler Alınıyor ---")

predictions = model.predict(test_generator)

predicted_classes = np.argmax(predictions, axis=1)

true_classes = test_generator.classes

class_names = list(test_generator.class_indices.keys())

print("\n--- Classification Report ---\n")

report = classification_report(
    true_classes,
    predicted_classes,
    target_names=class_names
)

print(report)

cm = confusion_matrix(true_classes, predicted_classes)

plt.figure(figsize=(8,6))

sns.heatmap(
    cm,
    annot=True,
    fmt='d',
    cmap='Blues',
    xticklabels=class_names,
    yticklabels=class_names
)

plt.xlabel("Tahmin Edilen")
plt.ylabel("Gerçek")
plt.title("Confusion Matrix")

plt.show()

