import cv2
import numpy as np

# This is a randomly named Python script that displays an image
image = cv2.imread('generated_image.jpg')
if image is not None:
    print("Image loaded successfully with shape:", image.shape)
    # In a headless environment, we'll just print info instead of displaying
else:
    print("Could not load image")
