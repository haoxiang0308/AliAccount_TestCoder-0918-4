import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image, display it, and save this script with a random name.
    """
    # Try to load a sample image (we'll create one if it doesn't exist)
    if os.path.exists(image_path):
        image = cv2.imread(image_path)
    else:
        # Create a sample image if one doesn't exist
        print(f"Sample image {image_path} not found, creating a sample image...")
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 0]  # Blue background
        # Draw some shapes to make it more interesting
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)
        cv2.putText(image, 'Sample Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        cv2.imwrite(image_path, image)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key in the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save this script with a random name
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image, display it, and save this script with a random name.
    """
    # Try to load a sample image (we'll create one if it doesn't exist)
    if os.path.exists(image_path):
        image = cv2.imread(image_path)
    else:
        # Create a sample image if one doesn't exist
        print(f"Sample image {image_path} not found, creating a sample image...")
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 0]  # Blue background
        # Draw some shapes to make it more interesting
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)
        cv2.putText(image, 'Sample Image', (70, 160), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
        cv2.imwrite(image_path, image)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key in the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate random filename and save this script
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(__doc__)
    
    print(f"This script has been saved with a random name: {random_filename}")

if __name__ == "__main__":
    load_display_save_image()
'''
    
    # Generate random filename and save this script
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"This script has been saved with a random name: {random_filename}")

if __name__ == "__main__":
    load_display_save_image()