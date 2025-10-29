import cv2
import numpy as np
import os
import random
import string

def generate_random_filename():
    """Generate a random Python filename"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_name}.py"

def process_image(image_path):
    """
    Load an image, attempt to display it (if possible), and save this script with a random name
    """
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Check if we're in a headless environment before attempting to display
    import os
    display_env = os.getenv('DISPLAY')
    if display_env is None or display_env == '':
        print("Running in headless environment, skipping image display")
        print(f"Image loaded successfully with shape: {image.shape}")
    else:
        # Try to display the image, but handle the case where display is not available
        try:
            cv2.imshow('Loaded Image', image)
            print("Press any key in the image window to close it and continue...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image displayed successfully")
        except cv2.error as e:
            print(f"Could not display image: {e}")
            print("Image loaded but not displayed due to display limitations")
    
    # Generate a random Python filename
    random_filename = generate_random_filename()
    
    # Read this script's content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new random filename
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")

if __name__ == "__main__":
    # For demonstration, you can replace this with any image path
    # If no image is provided, we'll try to find any image in the workspace
    import sys
    
    if len(sys.argv) > 1:
        image_path = sys.argv[1]
    else:
        # Look for any image file in the current directory
        image_extensions = ['.jpg', '.jpeg', '.png', '.bmp', '.tiff', '.tif']
        image_found = False
        for file in os.listdir('.'):
            if any(file.lower().endswith(ext) for ext in image_extensions):
                image_path = file
                image_found = True
                print(f"Using image found in directory: {image_path}")
                break
        
        if not image_found:
            print("No image file found in the directory.")
            print("Please provide an image path as an argument or place an image in this directory.")
            exit(1)
    
    process_image(image_path)