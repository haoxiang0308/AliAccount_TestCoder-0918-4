import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.jpg'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def load_display_save_image(image_path):
    """Load an image, display it if possible, and save it with a random name."""
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Check if we're in a headless environment
    has_display = True
    try:
        import os
        if not os.environ.get('DISPLAY'):
            has_display = False
            print("No display available in this environment, skipping display...")
    except:
        has_display = False
        print("Could not determine display availability, skipping display...")
    
    if has_display:
        try:
            # Display the image if possible
            cv2.imshow('Image', img)
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error:
            print("Error displaying image, skipping display...")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename('.jpg')
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, img)
    
    if success:
        print(f"Image saved as: {random_filename}")
    else:
        print("Error saving image")

# Example usage - we'll create a simple image if no image exists
if __name__ == "__main__":
    # Create a sample image if no image exists
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 50]  # Blue color background
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), -1)  # Green rectangle
    cv2.putText(sample_img, 'Sample', (90, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
    
    # Save the sample image temporarily
    temp_filename = "temp_sample.jpg"
    cv2.imwrite(temp_filename, sample_img)
    
    # Process the image
    load_display_save_image(temp_filename)
    
    # Clean up the temporary file
    if os.path.exists(temp_filename):
        os.remove(temp_filename)