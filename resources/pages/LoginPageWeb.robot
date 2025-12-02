*** Settings ***
Library     SeleniumLibrary


*** Variables ***
${URL}                  https://saucedemo.com
${BROWSER}              chrome
${USERNAME_FIELD}       id=user-name
${PASSWORD_FIELD}       id=password
${LOGIN_BUTTON}         id=login-button
${ERROR_MESSAGE}        xpath=//h3[@data-test='error']
${PRODUCT_TITLE}        css=div.inventory_list
${PRODUCT_HEADER}       css=span.title


*** Keywords ***
Open Login Page
    [Documentation]    Open browser and navigate to login page
    # Use Create Webdriver for Chrome matching latest Selenium 4.38 signature
    Create Webdriver    Chrome    options=${None}
    Go To    ${URL}
    Maximize Browser Window
    Wait Until Page Contains Element    ${LOGIN_BUTTON}    timeout=10s

Input Username
    [Documentation]    Enter username in the username field
    [Arguments]    ${username}
    Input Text    ${USERNAME_FIELD}    ${username}

Input Password
    [Documentation]    Enter password in the password field
    [Arguments]    ${password}
    Input Text    ${PASSWORD_FIELD}    ${password}

Click Login
    [Documentation]    Click the login button
    Click Button    ${LOGIN_BUTTON}

Should See Product List
    [Documentation]    Verify user is on products page
    Wait Until Page Contains Element    ${PRODUCT_TITLE}    timeout=10s
    Page Should Contain Element    ${PRODUCT_TITLE}
    Page Should Contain Element    ${PRODUCT_HEADER}

Should See Error Message
    [Documentation]    Verify error message is displayed
    [Arguments]    ${expected_message}
    Wait Until Page Contains    ${expected_message}    5s
    Element Should Be Visible    ${ERROR_MESSAGE}

Clear Username Field
    [Documentation]    Clear the username input field
    Clear Element Text    ${USERNAME_FIELD}

Clear Password Field
    [Documentation]    Clear the password input field
    Clear Element Text    ${PASSWORD_FIELD}

Verify Login Page Elements
    [Documentation]    Verify all login page elements are present
    Page Should Contain Element    ${USERNAME_FIELD}
    Page Should Contain Element    ${PASSWORD_FIELD}
    Page Should Contain Element    ${LOGIN_BUTTON}
    Element Should Be Visible    ${USERNAME_FIELD}
    Element Should Be Visible    ${PASSWORD_FIELD}
    Element Should Be Visible    ${LOGIN_BUTTON}

Get Error Message Text
    [Documentation]    Get the text of error message
    ${text}=    Get Text    ${ERROR_MESSAGE}
    RETURN    ${text}
