from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from webdriver_manager.chrome import ChromeDriverManager
from selenium.webdriver.chrome.service import Service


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
