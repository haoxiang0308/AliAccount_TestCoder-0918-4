#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script will extract the <title> tag from web pages and save them to a file.
"""

import requests
from bs4 import BeautifulSoup
import random
import string
from urllib.parse import urlparse


def scrape_page_title(url):
    """
    Scrape the title from a given URL.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"


def generate_random_filename(extension=".txt"):
    """
    Generate a random filename.
    
    Args:
        extension (str): File extension to use
        
    Returns:
        str: Randomly generated filename
    """
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"scraped_titles_{random_string}{extension}"


def scrape_titles_from_urls(urls):
    """
    Scrape titles from a list of URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results.append((url, title))
        print(f"Title: {title}\n")
    
    return results


def save_titles_to_file(titles_data, filename=None):
    """
    Save the scraped titles to a file.
    
    Args:
        titles_data (list): List of tuples containing (url, title)
        filename (str, optional): Name of the file to save to. If not provided, a random name will be generated.
        
    Returns:
        str: Name of the file that was saved
    """
    if filename is None:
        filename = generate_random_filename(".txt")
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles\n")
        f.write("=" * 50 + "\n\n")
        
        for url, title in titles_data:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-" * 50 + "\n")
    
    print(f"Titles saved to {filename}")
    return filename


def main():
    """
    Main function to demonstrate the scraping functionality.
    """
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Simple test page
        "https://example.com",       # Example domain
        "https://httpbin.org/robots.txt"  # This might not have a title
    ]
    
    print("Starting to scrape page titles...\n")
    
    # Scrape titles from the URLs
    titles_data = scrape_titles_from_urls(urls)
    
    # Save the results to a file
    save_titles_to_file(titles_data)
    
    print("Scraping completed!")


if __name__ == "__main__":
    main()