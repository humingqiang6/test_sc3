import cv2
import numpy as np
import os
import random
import string
import base64

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def load_process_and_save_image_to_py():
    # Create a simple test image
    test_img = np.zeros((100, 100, 3), dtype=np.uint8)  # Smaller image to avoid memory issues
    test_img[:] = [255, 100, 50]  # Blue, Green, Red
    # Add some text
    cv2.putText(test_img, 'Test', (30, 50), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image temporarily to demonstrate loading
    temp_image_path = "temp_image.jpg"
    cv2.imwrite(temp_image_path, test_img)
    
    # Load the image using OpenCV
    img = cv2.imread(temp_image_path)
    
    if img is None:
        print(f"Error: Could not load image")
        return
    
    print("Image loaded successfully")
    
    # Display the image (would be skipped in headless environment)
    print("Display functionality would be here in a GUI environment")
    
    # Generate a random filename with .py extension
    output_filename = generate_random_filename(".py")
    
    # Encode the image as base64 to store in the Python file
    _, buffer = cv2.imencode('.jpg', img)
    img_base64 = base64.b64encode(buffer).decode('utf-8')
    
    # Create content for the randomly named Python file that contains the image data
    py_content = f'''# Randomly generated Python script containing image data
# This file was created by saving an OpenCV processed image to a .py file
# Original image dimensions: {img.shape}

import numpy as np
import cv2
import base64

# Image data saved as base64 encoded string
image_base64 = "{img_base64}"

def load_image():
    """Load the saved image from this file."""
    img_bytes = base64.b64decode(image_base64)
    nparr = np.frombuffer(img_bytes, np.uint8)
    img = cv2.imdecode(nparr, cv2.IMREAD_COLOR)
    return img

def display_image():
    """Display the saved image."""
    img = load_image()
    cv2.imshow('Saved Image', img)
    cv2.waitKey(0)
    cv2.destroyAllWindows()

def save_image_to_file(filename="recovered_image.jpg"):
    """Save the image data to a file."""
    img = load_image()
    cv2.imwrite(filename, img)
    print(f"Image saved to {{filename}}")

if __name__ == "__main__":
    print("Image loaded from embedded data")
    print("Image shape:", load_image().shape)
    # Uncomment the lines below to display or save the image
    # display_image()
    # save_image_to_file()
'''
    
    # Write the Python content containing the image data to the randomly named file
    with open(output_filename, 'w') as f:
        f.write(py_content)
    
    print(f"Image saved to randomly named Python file: {output_filename}")
    
    # Clean up the temporary image file
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)

if __name__ == "__main__":
    load_process_and_save_image_to_py()