# Result
<img width="868" height="765" alt="image" src="https://github.com/user-attachments/assets/7f018062-06bc-4dc5-ab21-272221aeca8c" />
<img width="865" height="592" alt="image" src="https://github.com/user-attachments/assets/1e86ca87-7f6d-4648-98a4-029ef28ee277" />

# Indodax Automation Testing Framework

Comprehensive test automation framework for Web, Mobile, and API testing using Robot Framework.

## 📁 Project Structure

```
indodax_automation/
├── tests/
│   ├── ui/                    # Web UI tests
│   │   └── web_tests.robot
│   ├── mobile/                # Mobile app tests
│   │   └── mobile_tests.robot
│   └── api/                   # API tests
│       └── api_tests.robot
├── resources/
│   ├── pages/                 # Web page objects
│   │   ├── LoginPageWeb.robot
│   │   └── ProductPageWeb.robot
│   ├── pages_mobile/          # Mobile page objects
│   │   ├── LoginPageMobile.robot
│   │   └── ProductPageMobile.robot
│   └── api_validations.robot  # API validation keywords
├── robot_keywords/            # Custom Python keywords
│   ├── api_keywords.py
│   ├── web_keywords.py
│   └── xlsx_reader.py
├── locust/
│   └── locustfile.py          # Load testing with Locust
├── data/                      # Test data files
│   └── test_data.xlsx
├── results/                   # Test execution reports
├── requirements.txt           # Python dependencies
├── README.md
├── RUNNING_TESTS.md
├── PAGE_OBJECT_GUIDE.md
└── ANDROID_SETUP.md
```

## 🚀 Quick Start

### 1. Prerequisites

- Python 3.8 or higher
- Node.js and npm (for Appium)
- Java JDK 8 or higher
- Android Studio (for mobile testing)
- Chrome browser (for web testing)

### 2. Installation

#### Clone or Download the Project
```zsh
cd /Users/mekari/Downloads/indodax_automation
```

#### Create Virtual Environment
```zsh
python3 -m venv venv
source venv/bin/activate
```

#### Install Python Dependencies
```zsh
pip install -r requirements.txt
```

#### Install WebDriver for Chrome
```zsh
# Using Homebrew
brew install chromedriver

# Or download manually from:
# https://chromedriver.chromium.org/
```

## 🧪 Running Tests

### Run All Tests
```zsh
# Run all test suites
robot tests/
```

### Run Web Tests
```zsh
# Run all web tests (refactored suite)
robot tests/web_tests.robot
```

### Run Mobile Tests
```zsh
# Ensure emulator and Appium are running first!

# Run all mobile tests
robot tests/mobile/mobile_tests.robot

# Run with tags
robot --include smoke tests/mobile/mobile_tests.robot
robot --include positive tests/mobile/mobile_tests.robot
```

### Run API Tests
```zsh
# Run all API tests
robot tests/api_tests.robot
```

## 📊 Test Reports

After running tests, reports are generated:

- `output.xml` - Detailed test execution data
- `log.html` - Detailed test execution log
- `report.html` - High-level test report

View reports:
```zsh
open results/report.html
open results/log.html
```

## ⚡ Load Testing with Locust

The project includes a simple Locust setup to load test public API endpoints.

- Script: `locust/locustfile.py`
- Data source: `data/test_data.xlsx` (endpoints sheet)

Run Locust in headless mode (example):
```zsh
locust -f locust/locustfile.py \
  --host https://indodax.com \
  --headless -u 20 -r 5 -t 2m \
  --csv results/locust
```

Or start the web UI:
```zsh
locust -f locust/locustfile.py --host https://indodax.com
```

## 🏗️ Page Object Model Architecture

This framework uses Page Object Model (POM) design pattern:

### Web Page Objects (`resources/pages/`)
- `LoginPageWeb.robot` - Login page elements and keywords
- `ProductPageWeb.robot` - Product page elements and keywords
- Contains all locators and reusable keywords
- Test files use these keywords without knowing implementation details

### Mobile Page Objects (`resources/pages_mobile/`)
- `LoginPageMobile.robot` - Mobile login page elements and keywords
- `ProductPageMobile.robot` - Mobile products page elements and keywords
- Uses Appium locators (xpath, accessibility ID)

### API Validations (`resources/`)
- `api_validations.robot` - Common API validation keywords
- JSON structure validation
- Response validation helpers

## 🎯 Test Scenarios Coverage

### Web Tests (25+ scenarios)
- ✅ Valid login with different users
- ✅ Invalid credentials
- ✅ Empty fields validation
- ✅ Special characters handling
- ✅ SQL injection attempts
- ✅ XSS attempts
- ✅ Case sensitivity
- ✅ Long input handling
- ✅ Multiple login attempts
- ✅ UI elements verification

### Mobile Tests (20+ scenarios)
- ✅ Valid login scenarios
- ✅ Invalid credentials
- ✅ Field validation
- ✅ Security testing
- ✅ Edge cases
- ✅ Performance users
- ✅ Special characters
- ✅ Rapid button clicks

### API Tests (30+ scenarios)
- ✅ Positive scenarios (server time, ticker, summaries)
- ✅ Negative scenarios (invalid endpoints, methods)
- ✅ Edge cases (long paths, unicode)
- ✅ Performance testing
- ✅ Data validation
- ✅ Security testing
- ✅ Rate limiting
- ✅ HTTP methods validation
