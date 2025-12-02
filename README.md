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

## 📱 Android Setup for Mobile Testing

### 1. Install Android Studio

Download and install Android Studio from: https://developer.android.com/studio

### 2. Install Android SDK

Open Android Studio and install:
- Android SDK Platform Tools
- Android SDK Build-Tools
- Android Emulator
- System Image (e.g., Android 11.0 or 13.0)

### 3. Set Environment Variables

Add to your `~/.zshrc` or `~/.bash_profile`:

```zsh
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$PATH:$ANDROID_HOME/tools
export PATH=$PATH:$ANDROID_HOME/tools/bin
```

Apply changes:
```zsh
source ~/.zshrc
```

### 4. Create Android Virtual Device (AVD)

```zsh
# List available system images
sdkmanager --list

# Create AVD
avdmanager create avd -n emulator-5554 -k "system-images;android-30;google_apis;x86_64"

# Or create via Android Studio GUI:
# Tools > AVD Manager > Create Virtual Device
```

### 5. Install Appium

```zsh
# Install Appium globally
npm install -g appium

# Install Appium Doctor to check dependencies
npm install -g appium-doctor

# Check Appium setup
appium-doctor --android
```

### 6. Install Appium UiAutomator2 Driver

```zsh
appium driver install uiautomator2
```

### 7. Download SauceDemo Mobile App

Download the SauceDemo APK:
```zsh
# Option 1: Download from GitHub
curl -L -o ~/Downloads/SauceDemo.apk https://github.com/saucelabs/sample-app-mobile/releases/download/2.7.1/Android.SauceLabs.Mobile.Sample.app.2.7.1.apk

# Option 2: Download manually from:
# https://github.com/saucelabs/sample-app-mobile/releases
```

### 8. Update Mobile Test Configuration

Edit `tests/mobile/mobile_tests.robot` and update the app path:

```robot
Suite Setup    Open Application    http://localhost:4723/wd/hub
...    platformName=Android
...    deviceName=emulator-5554
...    app=/Users/YOUR_USERNAME/Downloads/SauceDemo.apk
...    automationName=UiAutomator2
```

### 9. Start Android Emulator

```zsh
# List available AVDs
emulator -list-avds

# Start emulator
emulator -avd emulator-5554 &

# Or start from Android Studio:
# Tools > AVD Manager > Click Play button
```

Verify emulator is running:
```zsh
adb devices
# Should show: emulator-5554    device
```

### 10. Start Appium Server

```zsh
# Start Appium in terminal
appium

# Or start with specific port and logs
appium --port 4723 --log appium.log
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

# Run with tags
robot --include smoke tests/web_tests.robot
robot --include positive tests/web_tests.robot
robot --include negative tests/web_tests.robot
robot --include security tests/web_tests.robot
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

# Run with tags
robot --include positive tests/api_tests.robot
robot --include negative tests/api_tests.robot
robot --include performance tests/api_tests.robot
robot --include security tests/api_tests.robot
```

### Run with Custom Output Directory
```zsh
robot --outputdir results tests/web_tests.robot
```

### Run Tests in Parallel
```zsh
# Install pabot
pip install robotframework-pabot

# Run tests in parallel
pabot --processes 3 tests/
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

## 🐛 Troubleshooting

### Appium Connection Issues
```zsh
# Kill existing Appium processes
killall node

# Restart Appium
appium --port 4723

# Check Appium status
curl http://localhost:4723/status
```

### Emulator Not Detected
```zsh
# Restart ADB
adb kill-server
adb start-server

# List devices
adb devices

# If emulator is offline
adb -s emulator-5554 reboot
```

### ChromeDriver Version Mismatch
```zsh
# Check Chrome version
google-chrome --version

# Install matching chromedriver
brew install chromedriver

# Or download from: https://chromedriver.chromium.org/
```

### Python Package Issues
```zsh
# Upgrade pip
pip install --upgrade pip

# Reinstall requirements
pip install -r requirements.txt --force-reinstall
```

## 📝 Adding New Tests

### Adding Web Test
1. Add locators to `resources/pages/LoginPageWeb.robot`
2. Create keywords for actions
3. Add test case to `tests/web_tests.robot`

### Adding Mobile Test
1. Inspect elements using Appium Inspector
2. Add locators to `resources/pages_mobile/LoginPageMobile.robot`
3. Create keywords
4. Add test case to `tests/mobile/mobile_tests.robot`

### Adding API Test
1. Add test case to `tests/api_tests.robot`
2. Use existing keywords or create new ones in `resources/api_validations.robot`

## 🔧 Configuration

### Browser Configuration
Edit `resources/pages/LoginPageWeb.robot`:
```robot
${BROWSER}    chrome    # Change to firefox, edge, safari
```

### Mobile App Configuration
Edit `tests/mobile/mobile_tests.robot`:
```robot
platformName=Android    # or iOS
deviceName=emulator-5554
app=/path/to/your/app.apk
```

### API Base URL
Edit `tests/api_tests.robot`:
```robot
${BASE_URL}    https://indodax.com    # Change to your API URL
```

## 📚 Additional Resources

- [Robot Framework User Guide](https://robotframework.org/robotframework/latest/RobotFrameworkUserGuide.html)
- [SeleniumLibrary Documentation](https://robotframework.org/SeleniumLibrary/)
- [AppiumLibrary Documentation](https://serhatbolsu.github.io/robotframework-appiumlibrary/AppiumLibrary.html)
- [RequestsLibrary Documentation](https://marketsquare.github.io/robotframework-requests/doc/RequestsLibrary.html)
- [Appium Documentation](http://appium.io/docs/en/latest/)

## 🤝 Contributing

1. Create feature branch
2. Add tests
3. Update documentation
4. Submit pull request

## 📄 License

This project is for educational and testing purposes.

---

**Happy Testing! 🚀**
