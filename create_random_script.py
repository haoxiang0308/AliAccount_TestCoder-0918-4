import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image 
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue background
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
    cv2.putText(sample_image, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
    
    # Check if we're in a headless environment before trying to display
    try:
        # Try to access display
        display_var = os.environ.get('DISPLAY')
        if display_var:
            # Display the image
            cv2.imshow('Original Image', sample_image)
            cv2.waitKey(1)  # Small wait to allow GUI to process
            cv2.destroyAllWindows()  # Close the window
            print("Image displayed successfully")
        else:
            print("No display available, skipping image display")
    except cv2.error:
        print("Could not display image (likely headless environment)")
    
    # Generate a random filename for the image
    random_image_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.jpg'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_image_filename, sample_image)
    
    if success:
        print(f"Image saved successfully as {random_image_filename}")
    else:
        print("Failed to save the image")
    
    # Now create a copy of this script with a random name
    script_content = '''import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension='.py'):
    """Generate a random filename with the specified extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image 
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 50]  # Blue background
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
    cv2.putText(sample_image, 'Test Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
    
    # Check if we're in a headless environment before trying to display
    try:
        # Try to access display
        display_var = os.environ.get('DISPLAY')
        if display_var:
            # Display the image
            cv2.imshow('Original Image', sample_image)
            cv2.waitKey(1)  # Small wait to allow GUI to process
            cv2.destroyAllWindows()  # Close the window
            print("Image displayed successfully")
        else:
            print("No display available, skipping image display")
    except cv2.error:
        print("Could not display image (likely headless environment)")
    
    # Generate a random filename for the image
    random_image_filename = "".join(random.choices(string.ascii_letters + string.digits, k=10)) + '.jpg'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_image_filename, sample_image)
    
    if success:
        print(f"Image saved successfully as {random_image_filename}")
    else:
        print("Failed to save the image")
    
    # This script has been saved with a random name as requested

if __name__ == "__main__":
    main()
'''
    
    # Generate a random filename for the Python script itself
    random_script_filename = generate_random_filename('.py')
    
    # Save this script with a random name
    with open(random_script_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Python script saved successfully as {random_script_filename}")

if __name__ == "__main__":
    main()