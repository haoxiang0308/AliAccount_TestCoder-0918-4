#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup.
This script demonstrates basic web scraping techniques.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or None if not found
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension.
    
    Returns:
        str: Random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for i in range(8))
    return f"scraped_titles_{random_part}.py"

def main():
    """
    Main function to demonstrate the web scraper.
    """
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",       # Example domain
        "https://httpbin.org/json"   # Another test page
    ]
    
    print("Scraping page titles...")
    titles = {}
    
    for url in urls:
        title = scrape_page_title(url)
        if title:
            titles[url] = title
            print(f"{url}: {title}")
    
    # Generate random filename
    random_filename = generate_random_filename()
    print(f"\nSaving results to: {random_filename}")
    
    # Write results to a Python file with random name
    with open(random_filename, 'w') as f:
        f.write("# Scraped page titles\n\n")
        f.write("page_titles = {\n")
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n\n")
        f.write("if __name__ == '__main__':\n")
        f.write("    for url, title in page_titles.items():\n")
        f.write("        print(f'{url}: {title}')\n")
    
    print(f"Results saved to {random_filename}")

if __name__ == "__main__":
    main()