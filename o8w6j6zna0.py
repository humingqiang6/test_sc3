import cv2
import numpy as np

# This is a randomly named Python script that works with images

# Load an image
img = cv2.imread('dmbhm5w9u6.jpg')
if img is not None:
    print("Image loaded in the random script!")
    print(f"Image shape: {img.shape}")
else:
    print("Could not load image")
