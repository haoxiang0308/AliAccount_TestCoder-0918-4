import cv2
import numpy as np
import os
import random
import string

def main():
    # Load an image (using a placeholder - you can replace this with your image path)
    # If no image is provided, we'll create a simple test image
    image_path = "test_image.jpg"  # Replace with your image path
    
    # Create a test image if the file doesn't exist
    if not os.path.exists(image_path):
        print("Test image not found, creating a sample image...")
        # Create a simple colored image for demonstration
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue, Green, Red values
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), 3)
        cv2.putText(sample_img, 'Test Image', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(image_path, sample_img)
    
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print("Error: Could not load image.")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Save this script to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write('''import cv2
import numpy as np
import os
import random
import string

def main():
    # Load an image (using a placeholder - you can replace this with your image path)
    # If no image is provided, we'll create a simple test image
    image_path = "test_image.jpg"  # Replace with your image path
    
    # Create a test image if the file doesn't exist
    if not os.path.exists(image_path):
        print("Test image not found, creating a sample image...")
        # Create a simple colored image for demonstration
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue, Green, Red values
        # Add some shapes to make it more interesting
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), 3)
        cv2.putText(sample_img, 'Test Image', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite(image_path, sample_img)
    
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print("Error: Could not load image.")
        return
    
    # Display the image
    cv2.imshow('Loaded Image', img)
    
    # Wait for a key press
    print("Press any key on the image window to continue...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # This is where the script saves itself with a random name
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    main()
''')
    
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    main()