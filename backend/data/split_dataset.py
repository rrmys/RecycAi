import os
import random
import shutil

SOURCE_DIR = "dataset"

TRAIN_DIR = "data/train"
VAL_DIR = "data/val"
TEST_DIR = "data/test"

TRAIN_SPLIT = 0.7
VAL_SPLIT = 0.2
TEST_SPLIT = 0.1

random.seed(42)

classes = os.listdir(SOURCE_DIR)

for cls in classes:

    class_path = os.path.join(SOURCE_DIR, cls)

    images = os.listdir(class_path)

    random.shuffle(images)

    total = len(images)

    train_end = int(total * TRAIN_SPLIT)
    val_end = train_end + int(total * VAL_SPLIT)

    train_images = images[:train_end]
    val_images = images[train_end:val_end]
    test_images = images[val_end:]

    os.makedirs(os.path.join(TRAIN_DIR, cls), exist_ok=True)
    os.makedirs(os.path.join(VAL_DIR, cls), exist_ok=True)
    os.makedirs(os.path.join(TEST_DIR, cls), exist_ok=True)

    for img in train_images:
        src = os.path.join(class_path, img)
        dst = os.path.join(TRAIN_DIR, cls, img)
        shutil.copy(src, dst)

    for img in val_images:
        src = os.path.join(class_path, img)
        dst = os.path.join(VAL_DIR, cls, img)
        shutil.copy(src, dst)

    for img in test_images:
        src = os.path.join(class_path, img)
        dst = os.path.join(TEST_DIR, cls, img)
        shutil.copy(src, dst)

    print(f"{cls} sınıfı bölündü.")

print("\nVeri seti başarıyla ayrıldı.")