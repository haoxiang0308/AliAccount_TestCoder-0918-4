#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import sys
import time

def scrape_page_titles(url):
    """
    Scrape the title from a given webpage URL.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Send GET request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content using BeautifulSoup
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Return the text content of the title tag, stripped of extra whitespace
            return title_tag.get_text().strip()
        else:
            return "No title found on the page"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"An error occurred: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_titles(url)
        results[url] = title
        # Be respectful and add a small delay between requests
        time.sleep(1)
    return results

if __name__ == "__main__":
    # Example URLs to scrape
    urls_to_scrape = [
        "https://httpbin.org/html",  # Test page with HTML content
        "https://example.com",       # Common example site
        "https://httpbin.org/robots.txt"  # This will likely not have a title
    ]
    
    print("Web Page Title Scraper")
    print("=" * 30)
    
    # Scrape multiple pages
    titles = scrape_multiple_pages(urls_to_scrape)
    
    # Print results
    for url, title in titles.items():
        print(f"\nURL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Example of scraping a single page
    if len(sys.argv) > 1:
        custom_url = sys.argv[1]
        print(f"\nScraping custom URL: {custom_url}")
        custom_title = scrape_page_titles(custom_url)
        print(f"Title: {custom_title}")