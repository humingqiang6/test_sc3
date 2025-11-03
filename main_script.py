import cv2
import numpy as np
import random
import string

def load_display_and_save_image():
    # Load an image from file
    image = cv2.imread('test_image.jpg')
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Print image info instead of displaying in a window (since we're in a headless environment)
    print(f"Image loaded successfully!")
    print(f"Image shape: {image.shape}")
    print(f"Image dtype: {image.dtype}")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'
    
    # Save this script to the randomly named file
    script_content = '''import cv2
import numpy as np
import random
import string

def load_display_and_save_image():
    # Load an image from file
    image = cv2.imread('test_image.jpg')
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Print image info instead of displaying in a window (since we're in a headless environment)
    print(f"Image loaded successfully!")
    print(f"Image shape: {image.shape}")
    print(f"Image dtype: {image.dtype}")
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.py'
    
    # Save this script to the randomly named file
    print(f"Script saved to {random_name}")
    
if __name__ == "__main__":
    load_display_and_save_image()
'''
    
    with open(random_name, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to {random_name}")

if __name__ == "__main__":
    load_display_and_save_image()