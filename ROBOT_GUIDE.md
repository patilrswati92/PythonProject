# Robot Framework - Launch URL Script Guide

## ✓ Your Script is Ready!

Your Robot Framework script has been successfully created and configured.

### Location:
- **Primary**: `C:\Users\rupes\PycharmProjects\PythonProject\LaunchUrl.robot`
- **Backup**: `C:\Users\rupes\PycharmProjects\PythonProject\.venv\Scripts\LaunchUrl.robot`

### What the Script Does:
1. Opens Chrome browser
2. Navigates to https://www.flipkart.com
3. Waits for 3 seconds
4. Closes the browser
5. Generates a test report

---

## How to Run the Script

### Option 1: Using Python Module (Recommended)
```powershell
cd C:\Users\rupes\PycharmProjects\PythonProject
.venv\Scripts\python -m robot LaunchUrl.robot
```

### Option 2: Using Robot Command Directly
```powershell
cd C:\Users\rupes\PycharmProjects\PythonProject
.venv\Scripts\robot LaunchUrl.robot
```

### Option 3: From PyCharm IDE
1. Right-click on `LaunchUrl.robot` file
2. Select "Run" 
3. Choose "Robot" from the dropdown

---

## What You Should See

When running the script:
1. **Chrome browser will open** - showing Flipkart website
2. **Waits for 3 seconds** - browser stays open during this time
3. **Browser closes automatically** - test completes
4. **Reports are generated**:
   - `log.html` - Detailed test log
   - `report.html` - Test summary report
   - `output.xml` - Machine-readable output

---

## Common Issues & Solutions

### Issue: "Chrome driver not found"
**Solution**: Install chromedriver
```powershell
.venv\Scripts\pip install webdriver-manager
```

### Issue: Browser opens and closes immediately
**This is NORMAL** - The script is designed to:
- Open browser ✓
- Wait 3 seconds ✓
- Close browser ✓

### Issue: "SeleniumLibrary not found"
**Solution**: Install SeleniumLibrary
```powershell
.venv\Scripts\pip install robotframework-seleniumlibrary
```

---

## Environment Setup (Already Completed)

- ✓ Python 3.14
- ✓ Robot Framework 7.4.1+
- ✓ SeleniumLibrary 6.8.0+
- ✓ Selenium 4.40.0
- ✓ Chrome 144.0+

---

## Script Content Reference

```robot
*** Settings ***
Library    SeleniumLibrary    timeout=10    run_on_failure=Screenshot

*** Keywords ***
Launch Web URL
    [Arguments]    ${url}
    Log    Starting browser automation
    Log    URL to open: ${url}
    Open Browser    ${url}    chrome
    Log    Browser opened successfully
    Sleep    3s
    Log    Closing browser
    Close Browser
    Log    Test completed successfully

*** Test Cases ***
Test Launch URL
    Launch Web URL    https://www.flipkart.com
```

---

## Customization

### Change the URL
Edit line 18 in `LaunchUrl.robot`:
```robot
Launch Web URL    https://www.example.com
```

### Change wait time
Edit line 12 in `LaunchUrl.robot`:
```robot
Sleep    10s    # Change 3s to any duration you want
```

### Change browser
Edit line 10 in `LaunchUrl.robot`:
```robot
Open Browser    ${url}    firefox    # Use firefox instead of chrome
```

---

## Need Help?

If you encounter errors:
1. Check the `log.html` file in the project directory
2. Look for red text indicating what failed
3. Verify all dependencies are installed:
   ```powershell
   .venv\Scripts\pip list | findstr robot
   ```

---

**Status**: ✓ Ready to Run
**Last Updated**: 2026-02-11

