*** Settings ***
Library             AppiumLibrary
Resource            ../resources/pages_mobile/LoginPageMobile.robot

Suite Setup         Open Mobile Application
Suite Teardown      Close Application
Test Teardown       Reset Application


*** Variables ***
${APPIUM_URL}           http://localhost:4723
${PLATFORM_NAME}        Android
${DEVICE_NAME}          emulator-5554
${AUTOMATION_NAME}      UiAutomator2
${APP_PATH}             /Users/mekari/Downloads/indodax_automation/mda-androidTest-2.2.0-25.apk
${NO_RESET}             true
${FULL_RESET}           false
${NEW_CMD_TIMEOUT}      120


*** Test Cases ***
Mobile - Valid Login
    [Documentation]    Should login successfully with valid credentials
    [Tags]    positive    smoke
    Input Username Mobile    standard_user
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Products Mobile

Mobile - Invalid Login
    [Documentation]    Should show error for invalid credentials
    [Tags]    negative
    Input Username Mobile    invalid_user
    Input Password Mobile    wrong_pass
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - Empty Credentials
    [Documentation]    Should show error for empty credentials
    [Tags]    negative    validation
    Input Username Mobile    ${EMPTY}
    Input Password Mobile    ${EMPTY}
    Click Login Mobile
    Should See Error Message Mobile    Username is required

Mobile - Locked Out User
    [Documentation]    Should show error for locked out user
    [Tags]    negative    security
    Input Username Mobile    locked_out_user
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Error Message Mobile    Sorry, this user has been locked out.

Mobile - Username Only
    [Documentation]    Should show error for missing password
    [Tags]    negative    validation
    Input Username Mobile    standard_user
    Input Password Mobile    ${EMPTY}
    Click Login Mobile
    Should See Error Message Mobile    Password is required

Mobile - Password Only
    [Documentation]    Should show error for missing username
    [Tags]    negative    validation
    Input Username Mobile    ${EMPTY}
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Error Message Mobile    Username is required

Mobile - UI Elements Present
    [Documentation]    Should see all login page elements
    [Tags]    ui    smoke
    Verify Login Elements Mobile

Mobile - Problem User Login
    [Documentation]    Should login with problem_user
    [Tags]    positive    edge
    Input Username Mobile    problem_user
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Products Mobile

Mobile - Performance Glitch User
    [Documentation]    Should login with performance_glitch_user
    [Tags]    positive    performance
    Input Username Mobile    performance_glitch_user
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Products Mobile

Mobile - Special Characters Username
    [Documentation]    Should handle special characters in username
    [Tags]    negative    validation
    Input Username Mobile    user@#$%
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - SQL Injection Attempt
    [Documentation]    Should handle SQL injection attempt
    [Tags]    negative    security
    Input Username Mobile    admin' OR '1'='1
    Input Password Mobile    password
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - Very Long Username
    [Documentation]    Should handle very long username
    [Tags]    negative    edge
    ${long_username}=    Evaluate    'a' * 500
    Input Username Mobile    ${long_username}
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - Very Long Password
    [Documentation]    Should handle very long password
    [Tags]    negative    edge
    Input Username Mobile    standard_user
    ${long_password}=    Evaluate    'b' * 500
    Input Password Mobile    ${long_password}
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - Case Sensitive Username
    [Documentation]    Username should be case sensitive
    [Tags]    negative    validation
    Input Username Mobile    STANDARD_USER
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - Case Sensitive Password
    [Documentation]    Password should be case sensitive
    [Tags]    negative    validation
    Input Username Mobile    standard_user
    Input Password Mobile    SECRET_SAUCE
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - Whitespace Username
    [Documentation]    Should handle whitespace in username
    [Tags]    negative    validation
    Input Username Mobile    ${SPACE}standard_user${SPACE}
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - Multiple Login Attempts
    [Documentation]    Should handle multiple failed login attempts
    [Tags]    negative    security
    Input Username Mobile    wrong_user
    Input Password Mobile    wrong_pass
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service
    Clear Username Field Mobile
    Clear Password Field Mobile
    Input Username Mobile    wrong_user2
    Input Password Mobile    wrong_pass2
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - Numeric Username
    [Documentation]    Should handle numeric username
    [Tags]    negative    validation
    Input Username Mobile    123456
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - Unicode Characters
    [Documentation]    Should handle unicode characters
    [Tags]    negative    edge
    Input Username Mobile    用户名
    Input Password Mobile    secret_sauce
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service

Mobile - Rapid Login Attempts
    [Documentation]    Should handle rapid login button clicks
    [Tags]    negative    performance
    Input Username Mobile    standard_user
    Input Password Mobile    wrong_pass
    Click Login Mobile
    Click Login Mobile
    Click Login Mobile
    Should See Error Message Mobile    Username and password do not match any user in this service


*** Keywords ***
Open Mobile Application
    [Documentation]    Open mobile application with Appium
    Open Application    ${APPIUM_URL}
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    app=${APP_PATH}
    ...    automationName=${AUTOMATION_NAME}
    ...    autoGrantPermissions=true
    ...    noReset=${NO_RESET}
    ...    fullReset=${FULL_RESET}
    ...    newCommandTimeout=${NEW_CMD_TIMEOUT}
