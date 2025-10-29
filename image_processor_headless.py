import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def load_display_save_image(image_path):
    """
    Load an image, display it (if possible), and save this script with a random name
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Try to display the image (this may fail in headless environments)
    try:
        cv2.imshow('Loaded Image', image)
        print("Press any key in the image window to close it and continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        print("Image displayed successfully")
    except cv2.error as e:
        print(f"Could not display image in this environment: {e}")
        print("Continuing without display...")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Read this script's content
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def load_display_save_image(image_path):
    """
    Load an image, display it (if possible), and save this script with a random name
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Try to display the image (this may fail in headless environments)
    try:
        cv2.imshow('Loaded Image', image)
        print("Press any key in the image window to close it and continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
        print("Image displayed successfully")
    except cv2.error as e:
        print(f"Could not display image in this environment: {e}")
        print("Continuing without display...")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Image processed and script saved as: {random_filename}")

if __name__ == "__main__":
    # You can change this path to any image you want to process
    image_path = "sample_image.jpg"  # Default path, you can change this
    
    # Check if the image exists, if not try to create a sample image
    if not os.path.exists(image_path):
        print(f"Image {image_path} not found. Creating a sample image...")
        # Create a sample image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue background
        # Draw some shapes
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
        cv2.putText(sample_img, "Sample", (90, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite("sample_image.jpg", sample_img)
        image_path = "sample_image.jpg"
        print(f"Sample image created: {image_path}")
    
    load_display_save_image(image_path)
'''
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Image processed and script saved as: {random_filename}")

if __name__ == "__main__":
    # You can change this path to any image you want to process
    image_path = "sample_image.jpg"  # Default path, you can change this
    
    # Check if the image exists, if not try to create a sample image
    if not os.path.exists(image_path):
        print(f"Image {image_path} not found. Creating a sample image...")
        # Create a sample image
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:] = [255, 100, 50]  # Blue background
        # Draw some shapes
        cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
        cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
        cv2.putText(sample_img, "Sample", (90, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
        cv2.imwrite("sample_image.jpg", sample_img)
        image_path = "sample_image.jpg"
        print(f"Sample image created: {image_path}")
    
    load_display_save_image(image_path)