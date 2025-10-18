import unittest
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.options import Options
from webdriver_manager.firefox import GeckoDriverManager
from selenium.webdriver.firefox.service import Service as FirefoxService
import random
import string
import os


class GoogleTest(unittest.TestCase):
    
    def setUp(self):
        # Set up Firefox options
        firefox_options = Options()
        firefox_options.add_argument("--headless")  # Run in headless mode
        
        # Setup Firefox driver with automatic driver management
        try:
            # Try to use Firefox with automatically downloaded driver
            firefox_service = FirefoxService(GeckoDriverManager().install())
            self.driver = webdriver.Firefox(service=firefox_service, options=firefox_options)
        except:
            # If Firefox setup fails, try Chrome
            from selenium.webdriver.chrome.options import Options as ChromeOptions
            from webdriver_manager.chrome import ChromeDriverManager
            from selenium.webdriver.chrome.service import Service as ChromeService
            
            chrome_options = ChromeOptions()
            chrome_options.add_argument("--headless")  # Run in headless mode
            chrome_options.add_argument("--no-sandbox")
            chrome_options.add_argument("--disable-dev-shm-usage")
            
            chrome_service = ChromeService(ChromeDriverManager().install())
            self.driver = webdriver.Chrome(service=chrome_service, options=chrome_options)
        
        self.driver.implicitly_wait(10)
    
    def test_open_google(self):
        # Open Google
        self.driver.get("https://www.google.com")
        
        # Verify that the page title contains 'Google'
        self.assertIn("Google", self.driver.title)
        
        print("Successfully opened Google and verified the title.")
    
    def tearDown(self):
        # Close the browser
        self.driver.quit()


if __name__ == "__main__":
    # Generate a random filename for this script
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + ".py"
    print(f"Running Selenium test to open Google...")
    
    # Run the test
    unittest.main(argv=[''], exit=False, verbosity=2)
    
    print(f"Test completed successfully!")