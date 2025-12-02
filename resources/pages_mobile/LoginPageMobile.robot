*** Settings ***
Library     AppiumLibrary


*** Variables ***
${USERNAME_FIELD}       xpath=//android.widget.EditText[1]
${PASSWORD_FIELD}       xpath=//android.widget.EditText[2]
${LOGIN_BUTTON}         xpath=//android.widget.Button
${PRODUCTS_LABEL}       PRODUCTS
${ERROR_MESSAGE}        xpath=//android.widget.TextView[@content-desc='error-message']


*** Keywords ***
Input Username Mobile
    [Documentation]    Enter username in mobile app
    [Arguments]    ${username}
    Wait Until Element Is Visible    ${USERNAME_FIELD}    10s
    Input Text    ${USERNAME_FIELD}    ${username}

Input Password Mobile
    [Documentation]    Enter password in mobile app
    [Arguments]    ${password}
    Wait Until Element Is Visible    ${PASSWORD_FIELD}    10s
    Input Text    ${PASSWORD_FIELD}    ${password}

Click Login Mobile
    [Documentation]    Click login button in mobile app
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    10s
    Click Element    ${LOGIN_BUTTON}

Should See Products Mobile
    [Documentation]    Verify products page is displayed
    Wait Until Page Contains    ${PRODUCTS_LABEL}    10s
    Page Should Contain Text    ${PRODUCTS_LABEL}

Should See Error Message Mobile
    [Documentation]    Verify error message is displayed
    [Arguments]    ${expected_message}
    Wait Until Page Contains    ${expected_message}    5s

Clear Username Field Mobile
    [Documentation]    Clear username field
    Clear Text    ${USERNAME_FIELD}

Clear Password Field Mobile
    [Documentation]    Clear password field
    Clear Text    ${PASSWORD_FIELD}

Verify Login Elements Mobile
    [Documentation]    Verify all login elements are present
    Wait Until Element Is Visible    ${USERNAME_FIELD}    10s
    Wait Until Element Is Visible    ${PASSWORD_FIELD}    10s
    Wait Until Element Is Visible    ${LOGIN_BUTTON}    10s
    Element Should Be Visible    ${USERNAME_FIELD}
    Element Should Be Visible    ${PASSWORD_FIELD}
    Element Should Be Visible    ${LOGIN_BUTTON}
