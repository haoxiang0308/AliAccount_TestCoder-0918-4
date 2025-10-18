import cv2
import numpy as np
import random
import string

def load_display_save_image(image_path="sample_image.jpg"):
    """
    Load an image, display it, and save it with a random filename
    """
    # Load an image from file
    img = cv2.imread(image_path)
    
    # Check if image is loaded successfully
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        # Create a sample image if the file doesn't exist
        img = np.zeros((300, 300, 3), dtype=np.uint8)
        img[:] = [255, 100, 0]  # Blue background
        cv2.putText(img, 'Sample Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        print("Created a sample image instead.")
    
    # Display the image in a window
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press
    print("Press any key to close the image window and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved successfully as {output_filename}")
    else:
        print(f"Failed to save image as {output_filename}")

if __name__ == "__main__":
    # You can specify the path to your image here
    # If the image doesn't exist, a sample image will be created
    load_display_save_image()