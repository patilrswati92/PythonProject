#!/usr/bin/env python
import subprocess
import sys

# Test 1: Check Robot Framework
print("=" * 50)
print("Testing Robot Framework Installation")
print("=" * 50)

try:
    result = subprocess.run([sys.executable, "-m", "robot", "--version"], capture_output=True, text=True)
    print("Robot Framework version:")
    print(result.stdout)
    if result.stderr:
        print("Error:", result.stderr)
except Exception as e:
    print(f"Error running robot: {e}")

# Test 2: Check SeleniumLibrary
print("\n" + "=" * 50)
print("Testing SeleniumLibrary Installation")
print("=" * 50)

try:
    from SeleniumLibrary import SeleniumLibrary
    print("✓ SeleniumLibrary imported successfully")
    print(f"  Location: {SeleniumLibrary.__file__}")
except Exception as e:
    print(f"✗ Error importing SeleniumLibrary: {e}")

# Test 3: Check Selenium
print("\n" + "=" * 50)
print("Testing Selenium Installation")
print("=" * 50)

try:
    from selenium import __version__
    print(f"✓ Selenium version: {__version__}")
except Exception as e:
    print(f"✗ Error importing Selenium: {e}")

print("\n" + "=" * 50)
print("All checks completed!")
print("=" * 50)

