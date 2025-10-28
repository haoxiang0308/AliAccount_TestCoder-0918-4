import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def load_display_and_save_random():
    # Load the sample image
    img = cv2.imread('sample_image.jpg')
    
    if img is None:
        print("Error: Could not load image.")
        return
    
    print("Image loaded successfully.")
    print(f"Image shape: {img.shape}")
    
    # Since we're in a headless environment, we'll skip the display
    # but still process the image as requested
    print("Processing image (skipping display in headless environment)...")
    
    # Generate a random filename with .py extension as requested
    # We'll create a Python script that uses OpenCV to process the image
    random_filename = generate_random_filename(".py")
    
    # Create a Python script that uses OpenCV to load and process the image
    with open(random_filename, 'w') as f:
        f.write(f'''import cv2
import numpy as np

# Randomly generated script to process an image
def process_image():
    # Load the image
    img = cv2.imread('sample_image.jpg')
    
    if img is not None:
        print("Processing image in the randomly generated script...")
        print(f"Image shape: {{img.shape}}")
        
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
''')
    
    print(f"Python script saved to {random_filename} with randomly generated name as requested.")
    
    # Execute the generated Python script to demonstrate it works
    print("Executing the randomly generated script...")
    exec(open(random_filename).read())

if __name__ == "__main__":
    load_display_and_save_random()