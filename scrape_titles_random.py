#!/usr/bin/env python3
"""
Web scraper to extract page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def get_page_title(url):
    """
    Fetch a webpage and extract its title
    """
    try:
        response = requests.get(url, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except requests.RequestException as e:
        return f"Error fetching {url}: {str(e)}"
    except Exception as e:
        return f"Unexpected error for {url}: {str(e)}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    """
    titles = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = get_page_title(url)
        titles[url] = title
        print(f"Title: {title}\n")
    return titles

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.py"

if __name__ == "__main__":
    # Example URLs to scrape (using more reliable test sites)
    urls_to_scrape = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",       # Example domain
        "https://httpbin.org/robots.txt"  # This likely won't have a title
    ]
    
    print("Starting web scraping for page titles...\n")
    
    titles = scrape_multiple_pages(urls_to_scrape)
    
    print("Scraping completed. Results:")
    for url, title in titles.items():
        print(f"{url} -> {title}")
    
    # Save results to a file
    with open("scraped_titles.txt", "w") as f:
        for url, title in titles.items():
            f.write(f"{url} -> {title}\n")
    
    print("\nResults saved to 'scraped_titles.txt'")
    
    # Demonstrate the random filename generation
    random_script_name = generate_random_filename()
    print(f"\nRandom script name generator: {random_script_name}")