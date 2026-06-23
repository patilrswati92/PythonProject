# Quick Commands for Running Parallel Robot Tests

## ⚡ QUICK START (Copy & Paste Ready)

### Option 1: Using PowerShell Script (Easiest)
```powershell
# Make the script executable and run it
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\run_parallel_tests.ps1
```

### Option 2: Direct Pabot Command
```powershell
# Run 3 processes in parallel (default)
pabot --outputdir results Scripts/

# Run with 4 processes
pabot --processes 4 --outputdir results Scripts/

# Run with maximum available processes (auto-detect CPU cores)
pabot --processes auto --outputdir results Scripts/
```

### Option 3: Run Individual Files in Parallel (Manual)
```powershell
# Open 3 separate PowerShell windows and run these commands in each:

# Window 1
robot --outputdir results/test1 Scripts/HomePg.robot

# Window 2
robot --outputdir results/test2 Scripts/SearchProd.robot

# Window 3
robot --outputdir results/test3 Scripts/LaunchUrl.robot

# Then merge results
rebot --outputdir results/merged results/test1/output.xml results/test2/output.xml results/test3/output.xml
```

---

## 📊 View Results After Execution

```powershell
# Open report in default browser
Invoke-Item results\report.html

# Open detailed log
Invoke-Item results\log.html
```

---

## 🔧 Advanced Options

```powershell
# Run with verbose output
pabot --verbose --outputdir results Scripts/

# Run with tags
pabot --include smoke --outputdir results Scripts/

# Run specific files only
pabot --outputdir results Scripts/SearchProd.robot Scripts/HomePg.robot

# Run with variable passing
pabot --variable BROWSER:Chrome --outputdir results Scripts/

# Run with timeout per test
pabot --variable TIMEOUT:30s --outputdir results Scripts/

# Run with listener for custom reporting
pabot --listener CustomListener.py --outputdir results Scripts/
```

---

## 📋 Comparison: Serial vs Parallel Execution

### Serial Execution (One at a time)
```powershell
robot Scripts/HomePg.robot
robot Scripts/SearchProd.robot
robot Scripts/LaunchUrl.robot
```
⏱️ Total time: Sum of all test times

### Parallel Execution (All at once)
```powershell
pabot Scripts/
```
⏱️ Total time: Time of longest test (MUCH FASTER! ⚡)

---

## 🛠️ Troubleshooting

### If Pabot command not found:
```powershell
pip install robotframework-pabot
```

### If Robot Framework not found:
```powershell
pip install robotframework
pip install robotframework-seleniumlibrary
```

### Check installed versions:
```powershell
robot --version
pabot --version
pip list | Select-String robot
```

### Run with debug output:
```powershell
pabot --loglevel DEBUG --outputdir results Scripts/
```

---

## 📁 Output File Locations

After running `pabot --outputdir results Scripts/`:
- `results/report.html` → Executive summary (open in browser) 📊
- `results/log.html` → Detailed execution log 📋
- `results/output.xml` → Machine-readable results 🔧
- `results/.pabot_metadata` → Parallel execution metadata 🏷️

---

## ✅ Before Running Tests

Make sure to check:
1. ✅ All `.robot` files have proper `*** Test Cases ***` sections
2. ✅ All resource files (Keywords, Locators) are properly linked
3. ✅ SeleniumLibrary is installed: `pip install robotframework-seleniumlibrary`
4. ✅ WebDriver is available (Chrome, Firefox, etc.)
5. ✅ Tests don't share browser instances or resource conflicts

---

## 🎯 Your Project Status

- ✅ Robot Framework: 7.4.1 installed
- ✅ Pabot: 5.2.2 installed
- 📁 Test files: 3 files (HomePg.robot, SearchProd.robot, LaunchUrl.robot)
- 🚀 Ready to run: `pabot --outputdir results Scripts/`

---

**Happy Testing! 🚀**

