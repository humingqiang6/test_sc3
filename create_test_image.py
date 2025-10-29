import cv2
import numpy as np

# Create a simple test image (a colored rectangle with some text)
width, height = 400, 300
image = np.zeros((height, width, 3), dtype=np.uint8)

# Fill with blue color
image[:, :] = (100, 150, 200)  # BGR format

# Draw a rectangle
cv2.rectangle(image, (50, 50), (350, 250), (0, 255, 0), 3)

# Add some text
cv2.putText(image, 'Test Image', (150, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)

# Save the image
cv2.imwrite('test_image.png', image)
print("Test image created: test_image.png")