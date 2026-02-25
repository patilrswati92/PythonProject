*** Settings ***
# Amazon Home Page Test Script
# This script contains keywords and test cases for interacting with the home page
Library    SeleniumLibrary
Resource   ../Locators/HomePg.txt
Resource    ../Keywords/HomePgKeywords.robot

*** Test Cases ***
# Test case to verify search functionality on Amazon
Test Search For Product
    # Call keyword to open Amazon website
Open Amazon Website
    Log    Test completed successfully




