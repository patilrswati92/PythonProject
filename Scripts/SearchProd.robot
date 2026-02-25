*** Settings ***
Library    SeleniumLibrary
Resource   ../Locators/HomePg.txt
Resource    ../Keywords/HomePgKeywords.robot
Resource    ../Keywords/SearchPgKeywords.robot

*** Test Cases ***
User Should Be Able To Search For FACEWASH Product On Amazon
    Given    Log    I have open Amazon website
                    Verify User opens Amazon website
    When     Log    I enter PRODUCT NAME in search field
                    Verify when User enters PRODUCT NAME in search field
    And      Log    I click search button
                    Verify user clicks search button
    Then     Log    I should see search results for PRODUCT NAME products
                    Verify search results should display PRODUCT NAME products






