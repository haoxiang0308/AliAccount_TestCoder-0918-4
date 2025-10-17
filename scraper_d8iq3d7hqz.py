#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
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
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None

def generate_random_filename():
    """
    Generate a random Python filename
    """
    letters = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters) for i in range(8))
    return f"scraped_titles_{random_string}.txt"

def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"
    ]
    
    titles = {}
    
    print("Scraping page titles...")
    for url in urls:
        print(f"Processing {url}...")
        title = scrape_page_title(url)
        if title:
            titles[url] = title
            print(f"Title: {title}")
    
    # Save results to a randomly named file
    output_filename = generate_random_filename()
    
    with open(output_filename, 'w', encoding='utf-8') as f:
        for url, title in titles.items():
            f.write(f"URL: {url}\nTitle: {title}\n\n")
    
    print(f"\nResults saved to {output_filename}")

if __name__ == "__main__":
    main()