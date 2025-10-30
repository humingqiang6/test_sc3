import cv2
import numpy as np
import random
import string

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Load an image from file
image_path = 'placeholder_image.jpg'
image = cv2.imread(image_path)

# Check if image is loaded successfully
if image is None:
    print(f"Error: Could not load image from {image_path}")
else:
    print(f"Image loaded successfully with shape: {image.shape}")

    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and close the window
    print("Press any key to close the image window...")
    cv2.waitKey(0)
    cv2.destroyAllWindows()

    # Save the image to a new file (not the Python script itself, but the image data)
    # Let's save the image with a random name but with .jpg extension
    random_image_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.jpg'
    cv2.imwrite(random_image_name, image)
    print(f"Image saved as: {random_image_name}")

    # Now create a Python script with a random name that contains OpenCV code
    random_script_name = generate_random_filename()
    
    # Write the Python script content
    script_content = f'''import cv2
import numpy as np

# This is a randomly named Python script that works with images

# Load an image
img = cv2.imread('{random_image_name}')
if img is not None:
    print("Image loaded in the random script!")
    # Display the image
    cv2.imshow('Image in Random Script', img)
    cv2.waitKey(0)
    cv2.destroyAllWindows()
else:
    print("Could not load image")
'''
    
    # Write the script to the randomly named file
    with open(random_script_name, 'w') as f:
        f.write(script_content)
    
    print(f"Random Python script created: {random_script_name}")