import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_api_script_to_random_file():
    """Save the API script content to a randomly named .py file"""
    
    # The content of the API script
    api_script_content = '''import requests
import json

def call_rest_api():
    """
    Function to call a REST API and print the response
    """
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            # Parse the JSON response
            data = response.json()
            
            # Print the response data
            print("API Response:")
            print(json.dumps(data, indent=2))
            
            return data
        else:
            print(f"Error: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()
'''
    
    # Generate a random filename
    random_filename = generate_random_filename()
    random_filepath = os.path.join("/workspace", random_filename)
    
    # Write the content to the randomly named file
    with open(random_filepath, 'w') as file:
        file.write(api_script_content)
    
    print(f"API script saved to randomly named file: {random_filepath}")
    return random_filepath

if __name__ == "__main__":
    save_api_script_to_random_file()