import cv2
import numpy as np
import random
import string
import os

def load_and_process_image(image_path):
    """
    Load an image, show basic info about it, and save the script with a random name
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Show basic info about the image instead of displaying it
    height, width, channels = img.shape
    print(f"Image loaded successfully!")
    print(f"Dimensions: {width}x{height}")
    print(f"Channels: {channels}")
    
    # Generate a random filename for this script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to the new random filename
    with open(random_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_name}")

if __name__ == "__main__":
    # For this example, we'll create a simple image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 0]  # Blue color background
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
        cv2.putText(sample_img, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(test_image_path, sample_img)
        print(f"Created test image: {test_image_path}")
    
    # Load and process the image
    load_and_process_image(test_image_path)