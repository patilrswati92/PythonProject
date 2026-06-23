*** Settings ***
# Import the locators from HomePg.txt file
Resource   ../Locators/HomePg.txt
Library    SeleniumLibrary

*** Keywords ***
# BDD Given-When-Then Keywords for Amazon Product Search

User opens Amazon website
    Open Browser    https://www.amazon.com/    chrome
    Maximize Browser Window
    Wait until element is visible    ${SEARCH_INPUT_FIELD}

User enters "${PRODUCT_NAME}" in search field
    Click element    ${SEARCH_INPUT_FIELD}
    Clear element text    ${SEARCH_INPUT_FIELD}
    Input text    ${SEARCH_INPUT_FIELD}    ${PRODUCT_NAME}


User clicks search button
    Sleep    1s
    Click element    ${SEARCH_BUTTON}
    Sleep    3s

Search results should display "${PRODUCT_NAME}" products
    Wait until page contains    ${PRODUCT_NAME}    timeout=10s


