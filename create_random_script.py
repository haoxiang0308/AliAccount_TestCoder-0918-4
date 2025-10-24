#!/usr/bin/env python3
"""
Script to create a randomly named Python file with BeautifulSoup scraping code
"""

import random
import string
import os

def generate_random_filename():
    """
    Generate a random filename with .py extension
    
    Returns:
        str: Random filename
    """
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

# Get the content of the beautifulsoup script
script_content = '''#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string


def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"Error parsing the page: {str(e)}"


def generate_random_filename():
    """
    Generate a random filename with .py extension
    
    Returns:
        str: Random filename
    """
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"


def main():
    """
    Main function to demonstrate the scraping functionality
    """
    print("Page Title Scraper using BeautifulSoup")
    print("-" * 40)
    
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"
    ]
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        print(f"Title: {title}")
        print("-" * 40)


if __name__ == "__main__":
    main()
'''

# Generate random filename
random_filename = generate_random_filename()

# Write the script content to the randomly named file
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"BeautifulSoup scraping script saved to: {random_filename}")