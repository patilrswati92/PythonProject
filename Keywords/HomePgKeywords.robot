*** Settings ***
# Import the locators from HomePg.txt file
Resource   ../Locators/HomePg.txt
Library    SeleniumLibrary

*** Keywords ***
# Keyword to open Amazon website

Open Amazon Website and Search For Product
    # Print log message to indicate browser is opening
    Log    Opening Amazon website in Chrome browser
    # Open Chrome browser and navigate to Amazon home page
    Open Browser    https://www.amazon.com/    chrome
    # Wait for page to load completely
    Wait until element is visible    ${SEARCH_INPUT_FIELD}
    # Print success message
    Log     Search bar is visible on the page
    Click element    ${SEARCH_INPUT_FIELD}
    Clear element text    ${SEARCH_INPUT_FIELD}
    Input text    ${SEARCH_INPUT_FIELD}    FACEWASH
    Sleep    2
    Click element    ${SEARCH_BUTTON}
    Sleep    5
    Log    Item search successfully



