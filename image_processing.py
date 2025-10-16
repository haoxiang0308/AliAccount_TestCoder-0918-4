import cv2
import numpy as np
import random
import string
import os

def load_display_save_image(image_path):
    """
    Load an image, display it if possible, and save it with a random filename
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Try to display the image, but handle headless environments
    try:
        # Check if we're in a headless environment
        import tkinter
        tk = tkinter.Tk()
        tk.withdraw()
        tk.destroy()
        
        # Display the image if possible
        cv2.imshow('Loaded Image', img)
        cv2.waitKey(0)  # Wait for a key press
        cv2.destroyAllWindows()  # Close the window
    except:
        print("Running in headless environment, skipping image display")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, img)
    
    if success:
        print(f"Image saved as {output_filename}")
    else:
        print("Error: Could not save image")

# Example usage
if __name__ == "__main__":
    # For demonstration, we'll create a simple image if no input file is provided
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 0]  # Blue color in BGR
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.putText(sample_img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the sample image temporarily
    temp_filename = "temp_sample.jpg"
    cv2.imwrite(temp_filename, sample_img)
    
    # Now process the image
    load_display_save_image(temp_filename)