import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image():
    # Create a simple test image
    img = np.zeros((200, 200, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Blue, Green, Red
    # Add some text
    cv2.putText(img, 'Test', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image temporarily to demonstrate loading
    temp_image_path = "temp_image.jpg"
    cv2.imwrite(temp_image_path, img)
    
    # Load the image using OpenCV
    loaded_img = cv2.imread(temp_image_path)
    
    if loaded_img is None:
        print(f"Error: Could not load image")
        return
    
    print("Image loaded successfully")
    
    # Since we're likely in a headless environment, we'll skip the display functionality
    print("Display functionality would be here in a GUI environment")
    
    # Clean up the temporary image file
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)
    
    return loaded_img

def save_script_to_random_file():
    # Get the current script content
    script_content = '''import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def load_and_display_image():
    # Create a simple test image
    img = np.zeros((200, 200, 3), dtype=np.uint8)
    img[:] = [255, 100, 50]  # Blue, Green, Red
    # Add some text
    cv2.putText(img, 'Test', (70, 100), cv2.FONT_HERSHEY_SIMPLEX, 1, (255, 255, 255), 2)
    
    # Save the image temporarily to demonstrate loading
    temp_image_path = "temp_image.jpg"
    cv2.imwrite(temp_image_path, img)
    
    # Load the image using OpenCV
    loaded_img = cv2.imread(temp_image_path)
    
    if loaded_img is None:
        print(f"Error: Could not load image")
        return
    
    print("Image loaded successfully")
    
    # Since we're likely in a headless environment, we'll skip the display functionality
    print("Display functionality would be here in a GUI environment")
    
    # Clean up the temporary image file
    if os.path.exists(temp_image_path):
        os.remove(temp_image_path)
    
    return loaded_img

if __name__ == "__main__":
    img = load_and_display_image()
    if img is not None:
        print("OpenCV image processing completed successfully")
        # Save this script to a randomly named .py file
        output_filename = generate_random_filename(".py")
        with open(__file__, 'r') as f:
            script_content = f.read()
        
        with open(output_filename, 'w') as f:
            f.write(script_content)
        
        print(f"Script saved to randomly named file: {output_filename}")
'''
    
    # Generate a random filename for the output
    output_filename = generate_random_filename(".py")
    
    # Write the script content to the randomly named file
    with open(output_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved to randomly named file: {output_filename}")

if __name__ == "__main__":
    img = load_and_display_image()
    if img is not None:
        print("OpenCV image processing completed successfully")
        # Save this script to a randomly named .py file
        save_script_to_random_file()