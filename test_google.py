from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service
import random
import string
import os


def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"


def test_open_google():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode for testing
    
    # Set up the Chrome driver with webdriver-manager
    service = Service(ChromeDriverManager().install())
    
    # Initialize the driver
    driver = webdriver.Chrome(service=service, options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google and verified the page title")
        
    finally:
        # Close the browser
        driver.quit()


if __name__ == "__main__":
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the Selenium test code
    selenium_test_code = '''
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options


def test_open_google():
    # Set up Chrome options
    chrome_options = Options()
    chrome_options.add_argument("--headless")  # Run in headless mode for testing
    
    # Set up the Chrome driver with webdriver-manager
    service = Service(ChromeDriverManager().install())
    
    # Initialize the driver
    driver = webdriver.Chrome(service=service, options=chrome_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google and verified the page title")
        
    finally:
        # Close the browser
        driver.quit()


if __name__ == "__main__":
    test_open_google()
'''
    
    # Write the test code to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(selenium_test_code)
    
    print(f"Selenium test saved to: {random_filename}")
    
    # Run the test from the newly created file
    test_open_google()