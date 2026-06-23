# How to Run Parallel Robot Files

## Overview
Robot Framework doesn't have native parallel execution support in the core framework. However, there are several ways to run your `.robot` files in parallel:

---

## **Method 1: Using Pabot (Recommended & Easiest)**

### Installation
```bash
pip install robotframework-pabot
```

### Running Parallel Tests
```bash
# Run all .robot files in parallel (across multiple test files)
pabot Scripts/

# Run specific robot files in parallel
pabot Scripts/HomePg.robot Scripts/SearchProd.robot Scripts/LaunchUrl.robot

# Run with custom number of processes (default is CPU count)
pabot --processes 4 Scripts/

# Run with detailed output
pabot --verbose Scripts/
```

### Example Commands
```bash
# Basic parallel execution
pabot Scripts/

# With output directory
pabot --outputdir results Scripts/

# With specific number of processes
pabot --processes 3 --outputdir results Scripts/
```

---

## **Method 2: Using Multiple Command Instances (Manual Parallel)**

Run multiple robot commands in separate terminal windows/PowerShell instances:

```powershell
# Terminal 1
robot --outputdir results\test1 Scripts/HomePg.robot

# Terminal 2
robot --outputdir results\test2 Scripts/SearchProd.robot

# Terminal 3
robot --outputdir results\test3 Scripts/LaunchUrl.robot
```

Then merge the results:
```bash
rebot --outputdir results/merged results/test1/output.xml results/test2/output.xml results/test3/output.xml
```

---

## **Method 3: Using Python Threading (Custom Script)**

Create a Python script to run tests in parallel:

```python
import subprocess
import threading
import os

robot_files = [
    'Scripts/HomePg.robot',
    'Scripts/SearchProd.robot',
    'Scripts/LaunchUrl.robot'
]

def run_robot_test(file_path):
    output_dir = f'results/{os.path.basename(file_path)}_output'
    cmd = ['robot', '--outputdir', output_dir, file_path]
    subprocess.run(cmd)

threads = []
for robot_file in robot_files:
    thread = threading.Thread(target=run_robot_test, args=(robot_file,))
    threads.append(thread)
    thread.start()

for thread in threads:
    thread.join()

print("All tests completed!")
```

---

## **Method 4: Using Pytest with xdist (If Tests in Python)**

If you convert tests to pytest format or have Python test files:
```bash
pip install pytest-xdist
pytest -n auto test_files/
```

---

## **Recommended Approach for Your Project**

### Step 1: Install Pabot
```bash
pip install robotframework-pabot
```

### Step 2: Run Parallel Tests
From your project root directory:
```bash
pabot --outputdir results --processes 3 Scripts/
```

### Step 3: View Results
- `results/log.html` - Detailed execution log
- `results/report.html` - Executive summary report

---

## **Common Pabot Options**

| Option | Description |
|--------|-------------|
| `--processes N` | Number of parallel processes (default: CPU count) |
| `--outputdir DIR` | Output directory for results |
| `--verbose` | Verbose output |
| `--exclude TAG` | Exclude tests with specific tag |
| `--include TAG` | Include only tests with specific tag |
| `--variable VAR:VALUE` | Pass variables to tests |

---

## **Important Notes**

⚠️ **Considerations for Parallel Execution:**
1. **Browser isolation**: Make sure each test opens its own browser instance
2. **Test independence**: Tests should be independent and not rely on shared state
3. **Resource conflicts**: Check if tests compete for resources
4. **Database**: If using databases, ensure transactions are isolated

---

## **Current Status**

Your project structure:
- ✅ Robot Framework 7.4.1 installed
- 📁 Test files: `HomePg.robot`, `SearchProd.robot`, `LaunchUrl.robot`
- 🎯 Next step: Install Pabot and run tests

**Ready to go? Run this command:**
```bash
pip install robotframework-pabot && pabot --outputdir results --processes 3 Scripts/
```

