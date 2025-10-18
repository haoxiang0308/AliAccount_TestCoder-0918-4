import cv2
import numpy as np

# Load and display an image
# For this example, we'll create a sample image since we're in a headless environment
image = np.zeros((300, 300, 3), dtype=np.uint8)
image[:] = [255, 100, 0]  # Blue background
cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)
cv2.putText(image, 'Sample Image', (70, 130), cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)

print("Image created in memory...")

# Since we're in a headless environment, we'll skip displaying and just save the image
cv2.imwrite('output_image.png', image)
print("Image saved as output_image.png")
