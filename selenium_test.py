import uuid
import os
from selenium import webdriver
from selenium.webdriver.firefox.options import Options
import geckodriver_autoinstaller

# Install and set up geckodriver
geckodriver_autoinstaller.install()

# Set up Firefox options
firefox_options = Options()
firefox_options.add_argument("--headless")  # Run in headless mode for testing environments

# Initialize the Firefox driver
driver = webdriver.Firefox(options=firefox_options)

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
random_filename = f"test_{str(uuid.uuid4())}.py"

# Save this script to the randomly named file
with open(random_filename, 'w') as f:
    f.write('''import uuid
import os
from selenium import webdriver
from selenium.webdriver.firefox.options import Options
import geckodriver_autoinstaller

# Install and set up geckodriver
geckodriver_autoinstaller.install()

# Set up Firefox options
firefox_options = Options()
firefox_options.add_argument("--headless")  # Run in headless mode for testing environments

# Initialize the Firefox driver
driver = webdriver.Firefox(options=firefox_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Verify that the page title contains "Google"
    assert "Google" in driver.title
    print("Successfully opened Google and verified the page title.")
    
finally:
    # Close the browser
    driver.quit()
''')

print(f"Test saved to randomly named file: {random_filename}")