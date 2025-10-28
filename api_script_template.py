import requests
import json
import random
import string

def make_api_call():
    """
    Makes a REST API call to a public API and prints the response
    """
    # Using JSONPlaceholder as a demo API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None

def save_to_random_file(content):
    """
    Saves content to a randomly named .py file
    """
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    with open(random_name, 'w') as file:
        file.write(content)
    
    print(f"Content saved to {random_name}")
    return random_name

if __name__ == "__main__":
    api_data = make_api_call()
    
    if api_data:
        # Create a Python script with the API response
        script_content = f'''# Auto-generated script with API data
import json

# API response data
api_response = {repr(api_data)}

print("API Response Data:")
print(json.dumps(api_response, indent=2))
'''
        random_filename = save_to_random_file(script_content)
        print(f"Script created: {random_filename}")