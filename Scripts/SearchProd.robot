*** Settings ***
Library    SeleniumLibrary
Resource   ../Locators/HomePg.txt
Resource   ../Keywords/SearchPgKeywords.robot

*** Test Cases ***
User Should Be Able To Search For FACEWASH Product On Amazon
    Log    ========================================
    Log    STEP 1: Given User opens Amazon website
    Log    ========================================
    Given User opens Amazon website

    Log    ========================================
    Log    STEP 2: When User enters "FACEWASH" in search field
    Log    ========================================
    When User enters "FACEWASH" in search field

    Log    ========================================
    Log    STEP 3: And User clicks search button
    Log    ========================================
    And User clicks search button

    Log    ========================================
    Log    STEP 4: Then Search results should display "FACEWASH" products
    Log    ========================================
    Then Search results should display "FACEWASH" products

    Log    ========================================
    Log    TEST COMPLETED SUCCESSFULLY!
    Log    ========================================
    [Teardown]    Close Browser






