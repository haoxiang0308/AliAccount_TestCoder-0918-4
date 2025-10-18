#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title of a webpage.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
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
        return f"Error fetching the page: {str(e)}"
    except Exception as e:
        return f"Error parsing the page: {str(e)}"

def generate_random_filename(extension=".py"):
    """
    Generate a random filename.
    
    Args:
        extension (str): The file extension to use
        
    Returns:
        str: A random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for i in range(8))
    return f"scraped_titles_{random_part}{extension}"

def save_script_as_random_file():
    """
    Save this script as a randomly named Python file.
    """
    # Get the content of this script
    script_content = '''#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title of a webpage.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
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
        return f"Error fetching the page: {str(e)}"
    except Exception as e:
        return f"Error parsing the page: {str(e)}"

def generate_random_filename(extension=".py"):
    """
    Generate a random filename.
    
    Args:
        extension (str): The file extension to use
        
    Returns:
        str: A random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for i in range(8))
    return f"scraped_titles_{random_part}{extension}"

def main():
    # Example usage
    url = input("Enter the URL to scrape the title from: ").strip()
    
    if not url:
        print("No URL provided, using example.com")
        url = "https://example.com"
    
    # Ensure URL has a scheme
    if not url.startswith(('http://', 'https://')):
        url = 'https://' + url
    
    title = scrape_page_title(url)
    print(f"Page title: {title}")
    
    # Save the result to a file
    filename = generate_random_filename(".txt")
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(f"URL: {url}\\n")
        f.write(f"Title: {title}\\n")
    
    print(f"Results saved to {filename}")

if __name__ == "__main__":
    main()'''

    # Generate a random filename with .py extension
    random_filename = generate_random_filename(".py")
    
    # Write the script content to the new file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(script_content)
    
    print(f"Script saved as: {random_filename}")
    return random_filename

def main():
    # Save this script as a randomly named file
    save_script_as_random_file()
    
    # Example usage of the scraping functionality
    url = input("Enter the URL to scrape the title from: ").strip()
    
    if not url:
        print("No URL provided, using example.com")
        url = "https://example.com"
    
    # Ensure URL has a scheme
    if not url.startswith(('http://', 'https://')):
        url = 'https://' + url
    
    title = scrape_page_title(url)
    print(f"Page title: {title}")
    
    # Save the result to a file
    filename = generate_random_filename(".txt")
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(f"URL: {url}\n")
        f.write(f"Title: {title}\n")
    
    print(f"Results saved to {filename}")

if __name__ == "__main__":
    main()