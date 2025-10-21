import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.jpg"

def main():
    # Create a sample image (since we don't have a specific image to load)
    # In a real scenario, you would load an existing image
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue, Green, Red values
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Display the image
    cv2.imshow('Sample Image', sample_image)
    print("Displaying sample image. Press any key to close the window and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, sample_image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Failed to save the image")

if __name__ == "__main__":
    main()