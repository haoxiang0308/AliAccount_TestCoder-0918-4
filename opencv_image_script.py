import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Load an image (using a placeholder path - you'll need to specify an actual image path)
    # For demonstration purposes, I'll create a simple synthetic image
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 50]  # Fill with orange color
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)
    
    # Display the image
    cv2.imshow('Loaded Image', image)
    print("Displaying image. Press any key to close the window and continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the script to a randomly named .py file
    random_filename = generate_random_filename('.py')
    
    # Get the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to: {random_filename}")

if __name__ == "__main__":
    main()