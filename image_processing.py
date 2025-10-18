import cv2
import numpy as np
import os
import sys
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a sample image if no image is provided
    # In a real scenario, you would load an actual image file
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.circle(sample_image, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_image, 'Sample Image', (70, 130), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("Displaying sample image...")
    cv2.imshow('Sample Image', sample_image)
    
    # Wait for a key press
    print("Press any key to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the image to a file (not the .py file though - that would be confusing)
    # Instead, let's save the script itself with a random name
    script_content = '''import cv2
import numpy as np

# Load and display an image
# For this example, we\'ll create a sample image
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 100, 0]  # Blue background
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)
cv2.putText(image, \'Sample Image\', (70, 130), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)

print("Displaying image...")
cv2.imshow(\'Image\', image)
cv2.waitKey(0)
cv2.destroyAllWindows()

# Optionally save the image to a file
cv2.imwrite(\'output_image.png\', image)
print("Image saved as output_image.png")
'''
    
    random_filename = generate_random_filename()
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Created new Python script: {random_filename}")
    
    # Also save the image
    cv2.imwrite('sample_output_image.png', sample_image)
    print("Saved sample image as sample_output_image.png")

if __name__ == "__main__":
    main()