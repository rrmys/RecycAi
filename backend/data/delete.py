import os
import random

ORGANIC_DIR = r"C:\Users\Monster\PycharmProjects\PythonProject\data\dataset\organic"
KEEP_COUNT = 3000

random.seed(42)

images = os.listdir(ORGANIC_DIR)

total_images = len(images)

print(f"Toplam görsel: {total_images}")

if total_images <= KEEP_COUNT:
    print("Silinecek görsel yok.")
else:

    random.shuffle(images)

    images_to_delete = images[KEEP_COUNT:]

    for img in images_to_delete:
        img_path = os.path.join(ORGANIC_DIR, img)
        os.remove(img_path)

    print(f"{len(images_to_delete)} görsel silindi.")
    print(f"{KEEP_COUNT} görsel bırakıldı.")