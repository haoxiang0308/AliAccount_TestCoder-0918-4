import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Create a simple image
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [255, 100, 0]  # Blue background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(image, 'OpenCV Demo', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Since we're in a headless environment, we'll skip displaying the image
    # and just save it directly
    print("Image created successfully")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the image as a Python script with the random filename
    script_content = f'''import cv2
import numpy as np

# This is a randomly named Python script that displays an image
image = cv2.imread('generated_image.jpg')
if image is not None:
    print("Image loaded successfully with shape:", image.shape)
    # In a headless environment, we'll just print info instead of displaying
else:
    print("Could not load image")
'''
    
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Saved image processing script as: {random_filename}")
    
    # Also save the generated image to disk so the random script can load it
    cv2.imwrite('generated_image.jpg', image)
    print("Saved generated image as: generated_image.jpg")

if __name__ == "__main__":
    main()