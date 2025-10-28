import cv2
import numpy as np
import random
import string

def main():
    # Load an image from file
    image_path = 'sample_image.jpg'
    image = cv2.imread(image_path)
    
    # Check if image is loaded successfully
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Print image info instead of displaying (since we're in a headless environment)
    print(f"Image loaded successfully. Shape: {image.shape}")
    
    # Generate a random filename for saving
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"output_{random_name}.jpg"
    
    # Save the image with the random name
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print(f"Image saved successfully as {output_filename}")
    else:
        print(f"Failed to save image as {output_filename}")

if __name__ == "__main__":
    main()