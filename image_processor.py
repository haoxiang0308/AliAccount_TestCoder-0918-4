import cv2
import numpy as np
import os
import sys
from datetime import datetime

def load_and_display_image(image_path):
    """
    Load an image, display it, and save it with a new name
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename for the saved image
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_filename = f"processed_image_{timestamp}.jpg"
    
    # Save the image with the new random name
    cv2.imwrite(random_filename, img)
    print(f"Image saved as: {random_filename}")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python image_processor.py <path_to_image>")
        sys.exit(1)
    
    image_path = sys.argv[1]
    load_and_display_image(image_path)