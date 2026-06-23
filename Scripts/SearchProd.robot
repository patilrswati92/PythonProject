*** Settings ***
Library    SeleniumLibrary
Resource   ../Locators/HomePg.txt
Resource   ../Keywords/SearchPgKeywords.robot

*** Test Cases ***
User Should Be Able To Search For FACEWASH Product On Amazon
    Log    STEP 1: Given User opens Amazon website
    Given User opens Amazon website
    Log    STEP 2: When User enters "FACEWASH" in search field

    When User enters "FACEWASH" in search field
    Log    STEP 3: And User clicks search button

    And User clicks search button

    Then Search results should display "FACEWASH" products
    Log    TEST COMPLETED SUCCESSFULLY!
    [Teardown]    Close Browser






