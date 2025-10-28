import cv2
import numpy as np

# Randomly generated script to process an image
def process_image():
    # Load the image
    img = cv2.imread('sample_image.jpg')
    
    if img is not None:
        print("Processing image in the randomly generated script...")
        print(f"Image shape: {img.shape}")
        
        # Perform some basic processing
        # Convert to grayscale
        gray = cv2.cvtColor(img, cv2.COLOR_BGR2GRAY)
        # Apply a simple blur
        blurred = cv2.GaussianBlur(img, (15, 15), 0)
        
        # Save processed images
        cv2.imwrite('processed_gray.jpg', gray)
        cv2.imwrite('processed_blurred.jpg', blurred)
        
        print("Image processing completed in the randomly generated script.")
    else:
        print("Could not load image")

if __name__ == "__main__":
    process_image()
