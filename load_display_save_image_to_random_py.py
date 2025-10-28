import cv2
import numpy as np
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def main():
    # Create a sample image since we may not have an existing image to load
    print("Creating a sample image...")
    image = np.zeros((300, 300, 3), dtype=np.uint8)
    image[:] = [50, 100, 150]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)  # Green rectangle
    cv2.circle(image, (150, 150), 50, (0, 255, 255), -1)       # Yellow circle
    cv2.putText(image, 'OpenCV Image', (80, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.6, (255, 255, 255), 2)
    
    print("Image created successfully")
    
    # Conceptually "display" the image (in a headless environment, we skip actual display)
    print("Image displayed (conceptually)")
    
    # Generate a random filename with .py extension
    random_py_filename = generate_random_filename(".py")
    
    # Save the image data to the randomly named Python file
    # Convert image to a format that can be stored in a Python file
    height, width, channels = image.shape
    image_code = f"""# Randomly generated Python file containing image data
# Image dimensions: {height} x {width} x {channels}
import numpy as np

# Image data as numpy array
image_data = np.array({repr(image.tolist())}, dtype=np.uint8)

# You can use this image_data variable to access the image
# Example usage:
# loaded_image = image_data
# cv2.imshow('Loaded Image', loaded_image)
# cv2.waitKey(0)
# cv2.destroyAllWindows()
"""
    
    # Write the image data to the randomly named Python file
    with open(random_py_filename, 'w') as f:
        f.write(image_code)
    
    print(f"Image data saved to randomly named Python file: {random_py_filename}")
    print("Process completed successfully!")

if __name__ == "__main__":
    main()