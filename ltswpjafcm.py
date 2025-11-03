#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script uses BeautifulSoup to scrape page titles from URLs.
"""

import requests
from bs4 import BeautifulSoup
import csv
import time
import random
from urllib.parse import urljoin, urlparse


def scrape_page_title(url):
    """
    Scrape the title of a webpage.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        list: List of dictionaries containing URL and title
    """
    results = []
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results.append({"url": url, "title": title})
        
        # Be respectful and add a small delay between requests
        if i < len(urls) - 1:  # Don't sleep after the last request
            time.sleep(random.uniform(0.5, 1.5))
    
    return results


def save_to_csv(data, filename="scraped_titles.csv"):
    """
    Save scraped data to a CSV file.
    
    Args:
        data (list): List of dictionaries containing URL and title
        filename (str): Output filename
    """
    with open(filename, mode='w', newline='', encoding='utf-8') as file:
        fieldnames = ['url', 'title']
        writer = csv.DictWriter(file, fieldnames=fieldnames)
        
        writer.writeheader()
        for row in data:
            writer.writerow(row)
    
    print(f"Data saved to {filename}")


def main():
    # Example URLs - you can modify this list with your target URLs
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",
        "https://httpbin.org/robots.txt",  # This will likely have no title
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_multiple_pages(urls)
    
    for result in results:
        print(f"URL: {result['url']}")
        print(f"Title: {result['title']}\n")
    
    # Save results to CSV
    save_to_csv(results)
    
    print("Scraping completed!")


if __name__ == "__main__":
    main()