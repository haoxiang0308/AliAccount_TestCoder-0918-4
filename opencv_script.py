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
    Load an image, display it, and save this script with a random name.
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
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Get the current script content
    script_content = '''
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
    Load an image, display it, and save this script with a random name.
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
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Get the current script content
    script_content = """ + repr(get_script_content()) + '''
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Write the script to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

def get_script_content():
    """Return the content of this script."""
    import inspect
    return inspect.getsource(load_display_save_image)

if __name__ == "__main__":
    load_display_save_image()
'''

    # Generate a random filename
    random_filename = generate_random_filename(".py")
    
    # Write the script to the new file
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

def get_script_content():
    """Return the content of this script."""
    import inspect
    return inspect.getsource(load_display_save_image)

if __name__ == "__main__":
    load_display_save_image()