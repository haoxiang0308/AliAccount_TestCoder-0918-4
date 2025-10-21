import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with specified extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image since we don't have a specific input image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Generate a random filename for the output image
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, sample_image)
    
    if success:
        print(f"Image created and saved successfully as: {random_filename}")
        
        # Load and display information about the saved image
        loaded_image = cv2.imread(random_filename)
        if loaded_image is not None:
            height, width, channels = loaded_image.shape
            print(f"Loaded image dimensions: {width}x{height}, Channels: {channels}")
        else:
            print("Failed to load the saved image")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    main()