import uuid
from selenium import webdriver
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.firefox.service import Service
from webdriver_manager.firefox import GeckoDriverManager
import os

# Set up Firefox options
firefox_options = Options()
firefox_options.add_argument("--headless")  # Run in headless mode for testing environments

# Set up the service with GeckoDriverManager
service = Service(GeckoDriverManager().install())

# Initialize the Firefox driver
driver = webdriver.Firefox(service=service, options=firefox_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Verify that the page title contains "Google"
    assert "Google" in driver.title
    print("Successfully opened Google and verified the page title.")
    
finally:
    # Close the browser
    driver.quit()

# Generate a random filename
random_filename = f"test_{str(uuid.uuid4())[:8]}.py"

# Save this test script to the randomly named file
script_content = '''import uuid
from selenium import webdriver
from selenium.webdriver.firefox.options import Options
from selenium.webdriver.firefox.service import Service
from webdriver_manager.firefox import GeckoDriverManager
import os

# Set up Firefox options
firefox_options = Options()
firefox_options.add_argument("--headless")  # Run in headless mode for testing environments

# Set up the service with GeckoDriverManager
service = Service(GeckoDriverManager().install())

# Initialize the Firefox driver
driver = webdriver.Firefox(service=service, options=firefox_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Verify that the page title contains "Google"
    assert "Google" in driver.title
    print("Successfully opened Google and verified the page title.")
    
finally:
    # Close the browser
    driver.quit()
'''

with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Test saved to randomly named file: {random_filename}")