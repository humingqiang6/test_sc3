import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image():
    # Create a sample image (since we don't know if a specific image exists)
    # In a real scenario, you would load an existing image with cv2.imread()
    sample_image = np.zeros((300, 300, 3), dtype=np.uint8)
    sample_image[:] = [255, 100, 0]  # Blue color background
    
    # Draw some shapes to make the image more interesting
    cv2.rectangle(sample_image, (50, 50), (250, 250), (0, 255, 0), 2)
    cv2.putText(sample_image, 'Sample Image', (70, 150), 
                cv2.FONT_HERSHEY_SIMPLEX, 0.7, (255, 255, 255), 2)
    
    print("Image created successfully")
    
    # Generate a random filename for the saved image
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, sample_image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
        return random_filename
    else:
        print("Failed to save image")
        return None

if __name__ == "__main__":
    print("Processing image...")
    saved_filename = process_image()
    if saved_filename:
        print(f"Final output file: {saved_filename}")
    else:
        print("Image processing failed.")