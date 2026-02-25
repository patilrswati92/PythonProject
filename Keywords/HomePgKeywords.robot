*** Settings ***
# Import the locators from HomePg.txt file
Resource   ../Locators/HomePg.txt
Library    SeleniumLibrary

*** Keywords ***


Verify User opens Amazon website
    Log    Opening Amazon website in Chrome browser
    Open Browser    https://www.amazon.com/    chrome
    Maximize Browser Window
    Wait until element is visible    ${SEARCH_INPUT_FIELD}    timeout=10s
    Log    Search bar is visible on the page

Verify when User enters PRODUCT NAME in search field
    Log    Entering product name: ${PRODUCT_NAME}
    Click element    ${SEARCH_INPUT_FIELD}
    Clear element text    ${SEARCH_INPUT_FIELD}
    Input text    ${SEARCH_INPUT_FIELD}    ${PRODUCT_NAME}
    Log    Product PRODUCT NAME entered in search field successfully

Verify user clicks search button
    Log    Clicking search button to perform search
    Sleep    1s
    Click element    ${SEARCH_BUTTON}
    Sleep    3s
    Log    Search button clicked successfully

Verify search results should display PRODUCT NAME products
    Log    Verifying search results are displayed
    Wait until page contains    ${PRODUCT_NAME}    timeout=10s
    Log    Search results page is displayed with PRODUCT_NAME products
    Log    PRODUCT NAME search completed successfully



