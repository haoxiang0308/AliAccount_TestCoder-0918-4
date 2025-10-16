import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image (or create one), save it, and save this script with a random name.
    """
    # Try to load a sample image (will create a blank one if it doesn't exist)
    image = None
    if os.path.exists(image_path):
        image = cv2.imread(image_path)
    
    # If no image exists, create a sample image
    if image is None:
        print("Sample image not found, creating a sample image...")
        image = np.zeros((400, 600, 3), dtype=np.uint8)
        # Draw some shapes to make it interesting
        cv2.rectangle(image, (100, 100), (300, 300), (0, 255, 0), -1)
        cv2.putText(image, 'Sample Image', (150, 200), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.circle(image, (300, 200), 50, (255, 0, 0), -1)
    
    # Save the image to a file instead of displaying it (since we're in a headless environment)
    output_image_path = "output_sample_image.jpg"
    cv2.imwrite(output_image_path, image)
    print(f"Image saved as: {output_image_path}")
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    load_display_save_image()