import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def process_and_save_script():
    """
    Create a sample image, and save this script to a randomly named .py file
    """
    # Create a sample image
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 50]  # Blue background
    # Draw some shapes
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_img, "Sample", (90, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    cv2.imwrite("sample_image.jpg", sample_img)
    print("Sample image created: sample_image.jpg")
    
    # Verify the image was loaded correctly by checking its properties
    loaded_image = cv2.imread("sample_image.jpg")
    if loaded_image is not None:
        height, width, channels = loaded_image.shape
        print(f"Image loaded successfully. Dimensions: {width}x{height}, Channels: {channels}")
    else:
        print("Error: Could not load the created image")
        return
    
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

def process_and_save_script():
    """
    Create a sample image, and save this script to a randomly named .py file
    """
    # Create a sample image
    sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_img[:] = [255, 100, 50]  # Blue background
    # Draw some shapes
    cv2.rectangle(sample_img, (50, 50), (250, 250), (0, 255, 0), 3)
    cv2.circle(sample_img, (150, 150), 50, (0, 0, 255), -1)
    cv2.putText(sample_img, "Sample", (90, 160), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    cv2.imwrite("sample_image.jpg", sample_img)
    print("Sample image created: sample_image.jpg")
    
    # Verify the image was loaded correctly by checking its properties
    loaded_image = cv2.imread("sample_image.jpg")
    if loaded_image is not None:
        height, width, channels = loaded_image.shape
        print(f"Image loaded successfully. Dimensions: {width}x{height}, Channels: {channels}")
    else:
        print("Error: Could not load the created image")
        return
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Image processed and script saved as: {random_filename}")

if __name__ == "__main__":
    process_and_save_script()
'''
    
    # Save this script with the random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Image processed and script saved as: {random_filename}")

if __name__ == "__main__":
    process_and_save_script()