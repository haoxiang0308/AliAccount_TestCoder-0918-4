import cv2
import numpy as np
import random
import string
import os

def main():
    # Load an image from file
    image_path = 'sample_image.jpg'
    
    # Check if image exists
    if not os.path.exists(image_path):
        print(f'Image {image_path} does not exist')
        return
    
    # Load the image
    image = cv2.imread(image_path)
    
    # Check if image was loaded successfully
    if image is None:
        print(f'Could not load image from {image_path}')
        return
    
    print(f'Image loaded successfully with shape: {image.shape}')
    
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press
    print('Press any key to close the image window...')
    cv2.waitKey(0)
    
    # Close all OpenCV windows
    cv2.destroyAllWindows()
    
    # Generate a random filename for the saved image
    chars = string.ascii_lowercase + string.digits
    random_filename = 'output_' + ''.join(random.choices(chars, k=10)) + '.jpg'
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f'Image saved successfully as {random_filename}')
    else:
        print('Failed to save image')

if __name__ == '__main__':
    main()
