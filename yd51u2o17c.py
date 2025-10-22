import cv2
import numpy as np
import random
import string

def generate_random_filename(ext='.py'):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{ext}"

# Example usage
print("OpenCV script loaded successfully!")
print("This is a randomly generated Python script using OpenCV.")
