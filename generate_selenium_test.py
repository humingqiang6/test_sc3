from selenium import webdriver
from selenium.webdriver.common.by import By
import time
import random
import string

def create_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_selenium_test():
    """Create the Selenium test code as a string"""
    test_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

def main():
    # Set up the webdriver
    driver = webdriver.Chrome()
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait a bit to see the page
        time.sleep(3)
        
        print("Google page opened successfully!")
        
    except Exception as e:
        print(f"An error occurred: {e}")
    
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    main()
'''
    return test_code

def main():
    # Generate the test code
    test_code = create_selenium_test()
    
    # Generate a random filename
    random_filename = create_random_filename()
    
    # Write the test code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(test_code)
    
    print(f"Selenium test saved to: {random_filename}")

if __name__ == "__main__":
    main()