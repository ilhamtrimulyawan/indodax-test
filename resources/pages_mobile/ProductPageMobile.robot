*** Settings ***
Library     AppiumLibrary


*** Variables ***
# Product Page Elements
${PRODUCT_HEADER_MOBILE}        xpath=//android.widget.TextView[@text='PRODUCTS']
${PRODUCT_ITEM_MOBILE}          xpath=//android.view.ViewGroup[contains(@content-desc, 'store item')]
${ADD_TO_CART_BTN_MOBILE}       xpath=//android.view.ViewGroup[@content-desc='Add To Cart button']
${CART_BADGE_MOBILE}            xpath=//android.widget.TextView[@content-desc='cart badge']
${CART_ICON_MOBILE}             xpath=//android.view.ViewGroup[@content-desc='cart badge']
${MENU_BUTTON_MOBILE}           xpath=//android.view.ViewGroup[@content-desc='open menu']
${LOGOUT_BUTTON_MOBILE}         xpath=//android.view.ViewGroup[@content-desc='menu item log out']


*** Keywords ***
Verify Products Page Mobile
    [Documentation]    Verify products page is displayed
    Wait Until Element Is Visible    ${PRODUCT_HEADER_MOBILE}    10s
    Element Should Be Visible    ${PRODUCT_HEADER_MOBILE}

Get Product Count Mobile
    [Documentation]    Get number of products on page
    ${elements}=    Get Matching Xpath Count    ${PRODUCT_ITEM_MOBILE}
    RETURN    ${elements}

Add Product To Cart Mobile
    [Documentation]    Add first product to cart
    [Arguments]    ${index}=1
    ${xpath}=    Set Variable    (${ADD_TO_CART_BTN_MOBILE})[${index}]
    Wait Until Element Is Visible    ${xpath}    10s
    Click Element    ${xpath}

Get Cart Count Mobile
    [Documentation]    Get cart item count
    ${count}=    Get Text    ${CART_BADGE_MOBILE}
    RETURN    ${count}

Open Cart Mobile
    [Documentation]    Navigate to shopping cart
    Click Element    ${CART_ICON_MOBILE}
    Wait Until Page Contains    MY CART    10s

Logout Mobile
    [Documentation]    Logout from mobile app
    Click Element    ${MENU_BUTTON_MOBILE}
    Wait Until Element Is Visible    ${LOGOUT_BUTTON_MOBILE}    10s
    Click Element    ${LOGOUT_BUTTON_MOBILE}
    Wait Until Element Is Visible    ${USERNAME_FIELD}    10s
