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
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except requests.RequestException as e:
        return f"Error fetching {url}: {str(e)}"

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

if __name__ == "__main__":
    # Example URLs to scrape (you can modify this list)
    urls_to_scrape = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",       # Example domain
        "https://httpbin.org/json"   # Another test page (though this might not have a title)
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