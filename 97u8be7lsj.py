import cv2
import numpy as np
import random
import string
import os

def load_and_save_image(image_path="sample_image.jpg"):
    """
    Load an image and save it with a random filename (headless version)
    """
    # Load an image from file
    img = cv2.imread(image_path)
    
    # Check if image is loaded successfully
    if img is None:
        print(f"Could not load image from {image_path}, creating a sample image instead.")
        # Create a sample image if the file doesn't exist
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue background
        cv2.putText(img, 'Sample Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved successfully as {output_filename}")
        print(f"File exists: {os.path.exists(output_filename)}")
        print(f"File size: {os.path.getsize(output_filename)} bytes")
    else:
        print(f"Failed to save image as {output_filename}")

if __name__ == "__main__":
    load_and_save_image()