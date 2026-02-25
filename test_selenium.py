#!/usr/bin/env python
"""Simple Selenium test to open a URL"""

from selenium import webdriver
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.common.by import By
import time

print("Starting browser automation test...")

try:
    # Create a Chrome driver
    print("Creating Chrome webdriver...")
    driver = webdriver.Chrome()

    # Navigate to URL
    url = "https://www.flipkart.com"
    print(f"Opening URL: {url}")
    driver.get(url)

    # Wait for page to load
    print("Waiting 10 seconds...")
    time.sleep(10)

    # Get page title
    try:
        print(f"Page title: {driver.title}")
    except:
        print("(Browser may have closed)")

    # Close browser
    print("Closing browser...")
    try:
        driver.quit()
    except:
        print("(Browser already closed)")

    print("✓ Test completed successfully!")

except Exception as e:
    print(f"✗ Error: {e}")
    import traceback
    traceback.print_exc()



