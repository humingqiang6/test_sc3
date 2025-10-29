import os
import random
import string
from datetime import datetime

def generate_random_filename(extension=".vba"):
    """Generate a random filename with the given extension."""
    # Create a random string of letters and numbers
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"macro_{random_string}_{timestamp}{extension}"

def read_macro_content():
    """Read the content of the original macro file."""
    with open('/workspace/format_excel_macro.vba', 'r') as file:
        return file.read()

def save_randomly_named_vba():
    """Save the macro content to a randomly named .vba file."""
    macro_content = read_macro_content()
    random_filename = generate_random_filename()
    random_filepath = f"/workspace/{random_filename}"
    
    with open(random_filepath, 'w') as file:
        file.write(macro_content)
    
    print(f"VBA macro saved to: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    save_randomly_named_vba()