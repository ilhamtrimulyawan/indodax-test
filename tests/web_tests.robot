*** Settings ***
Library             SeleniumLibrary
Resource            ../resources/pages/LoginPageWeb.robot

Test Setup          Open Login Page
Test Teardown       Close Browser


*** Test Cases ***
Web - Valid Login
    [Documentation]    Should login successfully with valid credentials
    [Tags]    positive    smoke
    Input Username    standard_user
    Input Password    secret_sauce
    Click Login
    Should See Product List

Web - Invalid Login
    [Documentation]    Should show error for invalid credentials
    [Tags]    negative
    Input Username    invalid_user
    Input Password    wrong_pass
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - Empty Credentials
    [Documentation]    Should show error for empty credentials
    [Tags]    negative    validation
    Input Username    ${EMPTY}
    Input Password    ${EMPTY}
    Click Login
    Should See Error Message    Epic sadface: Username is required

Web - Locked Out User
    [Documentation]    Should show error for locked out user
    [Tags]    negative    security
    Input Username    locked_out_user
    Input Password    secret_sauce
    Click Login
    Should See Error Message    Epic sadface: Sorry, this user has been locked out.

Web - Username Only
    [Documentation]    Should show error for missing password
    [Tags]    negative    validation
    Input Username    standard_user
    Input Password    ${EMPTY}
    Click Login
    Should See Error Message    Epic sadface: Password is required

Web - Password Only
    [Documentation]    Should show error for missing username
    [Tags]    negative    validation
    Input Username    ${EMPTY}
    Input Password    secret_sauce
    Click Login
    Should See Error Message    Epic sadface: Username is required

Web - UI Elements Present
    [Documentation]    Should see all login page elements
    [Tags]    ui    smoke
    Verify Login Page Elements

Web - Problem User Login
    [Documentation]    Should login with problem_user
    [Tags]    positive    edge
    Input Username    problem_user
    Input Password    secret_sauce
    Click Login
    Should See Product List

Web - Performance Glitch User
    [Documentation]    Should login with performance_glitch_user
    [Tags]    positive    performance
    Input Username    performance_glitch_user
    Input Password    secret_sauce
    Click Login
    Should See Product List

Web - Special Characters in Username
    [Documentation]    Should show error for special characters
    [Tags]    negative    validation
    Input Username    user@#$%
    Input Password    secret_sauce
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - SQL Injection Attempt
    [Documentation]    Should handle SQL injection attempt
    [Tags]    negative    security
    Input Username    admin' OR '1'='1
    Input Password    password
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - XSS Attempt in Username
    [Documentation]    Should handle XSS attempt
    [Tags]    negative    security
    Input Username    <script>alert('XSS')</script>
    Input Password    secret_sauce
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - Very Long Username
    [Documentation]    Should handle very long username
    [Tags]    negative    edge
    ${long_username}=    Evaluate    'a' * 1000
    Input Username    ${long_username}
    Input Password    secret_sauce
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - Very Long Password
    [Documentation]    Should handle very long password
    [Tags]    negative    edge
    Input Username    standard_user
    ${long_password}=    Evaluate    'b' * 1000
    Input Password    ${long_password}
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - Uppercase Username Login
    [Documentation]    Should login successfully with an uppercase username
    [Tags]    positive
    Input Username    STANDARD_USER
    Input Password    secret_sauce
    Click Login
    Should See Product List

Web - Case Sensitive Password
    [Documentation]    Password should be case sensitive
    [Tags]    negative    validation
    Input Username    standard_user
    Input Password    SECRET_SAUCE
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - Whitespace in Username
    [Documentation]    Should handle whitespace in username
    [Tags]    negative    validation
    Input Username    ${SPACE}standard_user${SPACE}
    Input Password    secret_sauce
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - Multiple Login Attempts
    [Documentation]    Should handle multiple failed login attempts
    [Tags]    negative    security
    Input Username    wrong_user
    Input Password    wrong_pass
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service
    Clear Username Field
    Clear Password Field
    Input Username    wrong_user2
    Input Password    wrong_pass2
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - Numeric Username
    [Documentation]    Should handle numeric username
    [Tags]    negative    validation
    Input Username    123456
    Input Password    secret_sauce
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - Unicode Characters
    [Documentation]    Should handle unicode characters
    [Tags]    negative    edge
    Input Username    用户名
    Input Password    secret_sauce
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service

Web - Empty Space Password
    [Documentation]    Should handle space-only password
    [Tags]    negative    validation
    Input Username    standard_user
    Input Password    ${SPACE}${SPACE}${SPACE}
    Click Login
    Should See Error Message    Epic sadface: Username and password do not match any user in this service
