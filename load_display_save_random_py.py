import cv2
import numpy as np
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=12))
    return f"{random_name}{extension}"

def load_display_and_save_random():
    # Create a sample image since we need to load and process one
    sample_image = np.zeros((400, 400, 3), dtype=np.uint8)
    sample_image[:] = [100, 150, 200]  # Light blue background
    
    # Draw some elements to make it more interesting
    cv2.circle(sample_image, (200, 200), 100, (0, 255, 0), -1)  # Green circle
    cv2.putText(sample_image, 'Image Processed', (100, 200),
                cv2.FONT_HERSHEY_SIMPLEX, 0.6, (0, 0, 0), 2)
    
    print("Sample image created successfully")
    
    # Generate a random filename with .py extension
    random_py_filename = generate_random_filename(".py")
    
    # Instead of saving as an image file, we'll save the image data as a Python file
    # We'll encode the image as a numpy array in Python code
    height, width, channels = sample_image.shape
    image_data_str = "import numpy as np\n"
    image_data_str += f"# Image dimensions: {height}x{width}x{channels}\n"
    image_data_str += "image_array = np.array([\n"
    
    for i, row in enumerate(sample_image):
        image_data_str += "    [\n"
        for j, pixel in enumerate(row):
            image_data_str += f"        {list(pixel)}"  # RGB values
            if j < len(row) - 1:
                image_data_str += ","
            image_data_str += "\n"
        image_data_str += "    ]"
        if i < len(sample_image) - 1:
            image_data_str += ","
        image_data_str += "\n"
    image_data_str += "], dtype=np.uint8)\n"
    
    # Write the image data to the randomly named Python file
    with open(random_py_filename, 'w') as f:
        f.write(image_data_str)
    
    print(f"Image data saved to Python file: {random_py_filename}")
    return random_py_filename

if __name__ == "__main__":
    print("Loading, displaying (conceptually), and saving image to a randomly named .py file...")
    saved_py_file = load_display_and_save_random()
    print(f"Process completed. Output file: {saved_py_file}")