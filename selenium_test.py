import random
import string
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

# Set up Chrome options (headless for running without GUI)
chrome_options = Options()
chrome_options.add_argument("--headless")  # Remove this if you want to see the browser window
chrome_options.add_argument("--no-sandbox")
chrome_options.add_argument("--disable-dev-shm-usage")

# Initialize the Chrome driver
driver = webdriver.Chrome(options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(2)
    
    # Verify that we're on the Google page by checking the title
    assert "Google" in driver.title
    print("Successfully opened Google!")
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the Selenium test content
    test_content = '''from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
import time

# Set up Chrome options
chrome_options = Options()
chrome_options.add_argument("--headless")  # Remove this if you want to see the browser window
chrome_options.add_argument("--no-sandbox")
chrome_options.add_argument("--disable-dev-shm-usage")

# Initialize the Chrome driver
driver = webdriver.Chrome(options=chrome_options)

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(2)
    
    # Verify that we're on the Google page by checking the title
    assert "Google" in driver.title
    print("Successfully opened Google!")
    
    print("Selenium test completed successfully!")

finally:
    # Close the browser
    driver.quit()
'''
    
    # Write the test content to the randomly named file
    with open(f"/workspace/{random_filename}", 'w') as f:
        f.write(test_content)
    
    print(f"Selenium test saved to: /workspace/{random_filename}")
    
finally:
    # Close the browser
    driver.quit()