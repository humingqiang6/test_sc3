import cv2
import numpy as np

# Create a simple placeholder image with OpenCV
img = np.zeros((300, 300, 3), dtype=np.uint8)
img[:] = [255, 100, 100]  # Blue background

# Draw some shapes to make it more interesting
cv2.rectangle(img, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
cv2.circle(img, (150, 150), 50, (0, 0, 255), -1)  # Red circle

# Save the placeholder image
cv2.imwrite('placeholder_image.jpg', img)
print("Placeholder image created: placeholder_image.jpg")