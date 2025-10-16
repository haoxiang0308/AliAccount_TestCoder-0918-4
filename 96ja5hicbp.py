import cv2
import numpy as np

# Load an image
img = cv2.imread("temp_created_img.jpg")

if img is not None:
    # Display the image if possible
    try:
        cv2.imshow('Loaded Image', img)
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except:
        print("Display not available")
        
    # You can perform operations on the image here
    print("Image shape:", img.shape)
else:
    print("Could not load image")
