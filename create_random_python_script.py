import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image_and_create_random_py():
    # Create a simple test image
    test_img = np.zeros((300, 300, 3), dtype=np.uint8)
    test_img[:] = [255, 100, 50]  # Blue, Green, Red
    # Add some text
    cv2.putText(test_img, 'Test Image', (50, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image temporarily to demonstrate loading
    temp_image_path = "temp_image.jpg"
    cv2.imwrite(temp_image_path, test_img)
    
    # Load the image using OpenCV
    img = cv2.imread(temp_image_path)
    
    if img is None:
        print(f"Error: Could not load image")
        return
    
    print("Image loaded successfully (display skipped in headless environment)")
    
    # Generate a random filename with .py extension as requested
    output_filename = generate_random_filename(".py")
    
    # Create content for the randomly named Python file
    py_content = f'''# Randomly generated Python script
# This script was created as part of an OpenCV image processing task
# Original image dimensions: {img.shape}

import cv2
import numpy as np

def load_and_display_image():
    # This would be the image data processed by the original script
    print("This is a randomly named Python file created from an OpenCV project")
    print("Original image shape was: {img.shape}")

if __name__ == "__main__":
    load_and_display_image()
'''
    
    # Write the Python content to the randomly named file
    with open(output_filename, 'w') as f:
        f.write(py_content)
    
    print(f"Randomly named Python file created: {output_filename}")
    
    # Clean up the temporary image file
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)

if __name__ == "__main__":
    process_image_and_create_random_py()