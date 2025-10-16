import cv2
import numpy as np
import random
import string

def create_and_save_random_py():
    """
    Create an image, save it, and save the script itself with a random .py filename
    """
    # Create a sample image
    img = np.zeros((300, 300, 3), dtype=np.uint8)
    img[:] = [255, 100, 0]  # Blue color in BGR
    cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.putText(img, 'Sample Image', (70, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image temporarily
    temp_img_name = "temp_created_img.jpg"
    cv2.imwrite(temp_img_name, img)
    
    # Load and (attempt to) display the image
    loaded_img = cv2.imread(temp_img_name)
    
    if loaded_img is not None:
        print("Image loaded successfully")
        
        # Check for display availability before attempting to display
        try:
            import tkinter
            tk = tkinter.Tk()
            tk.withdraw()
            tk.destroy()
            display_available = True
        except:
            display_available = False
            
        if display_available:
            try:
                # Display the image if possible
                cv2.imshow('Created Image', loaded_img)
                cv2.waitKey(1)  # Brief wait to process window events
                cv2.destroyAllWindows()
            except:
                print("Display not available, skipping image display")
        else:
            print("Running in headless environment, skipping image display")
        
        # Generate a random filename with .py extension as per requirement
        random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
        output_filename = f"{random_name}.py"
        
        # Save the core functionality as a new .py file with random name
        script_content = '''import cv2
import numpy as np

# Load an image
img = cv2.imread("temp_created_img.jpg")

if img is not None:
    # Display the image if possible
    try:
        cv2.imshow('Loaded Image', img)
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    except:
        print("Display not available")
        
    # You can perform operations on the image here
    print("Image shape:", img.shape)
else:
    print("Could not load image")
'''
        
        with open(output_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Python script saved as {output_filename}")
        
        # Clean up temporary image file
        import os
        os.remove(temp_img_name)
    else:
        print("Failed to load the image")

if __name__ == "__main__":
    create_and_save_random_py()