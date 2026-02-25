*** Settings ***
# Import SeleniumLibrary with a 10-second timeout and screenshot on failure
Library    SeleniumLibrary    timeout=10    run_on_failure=Screenshot

*** Keywords ***

Launch Web URL
    # Accept URL as an argument
    [Arguments]    ${url}
    # Print a log message indicating browser automation is starting
    Log    Starting browser automation
    # Print the URL that will be opened
    Log    URL to open: ${url}
    # Open a Chrome browser and navigate to the provided URL
    Open Browser    ${url}    chrome
    # Print a log message confirming the browser opened successfully
    Log    Browser opened successfully
    Sleep    3s
    Log    Closing browser
    Close Browser
    # Print a log message confirming the test completed successfully
    Log    Test completed successfully

*** Test Cases ***
# Define a test case to verify launching a URL
Test Launch URL
    # Call the Launch Web URL keyword with Flipkart URL
    Launch Web URL    https://www.flipkart.com