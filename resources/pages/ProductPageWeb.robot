*** Settings ***
Library     SeleniumLibrary


*** Variables ***
# Product Page Elements
${PRODUCT_HEADER}           css=span.title
${PRODUCT_CONTAINER}        css=div.inventory_list
${PRODUCT_ITEM}             css=div.inventory_item
${ADD_TO_CART_BUTTON}       xpath=//button[contains(text(), 'Add to cart')]
${SHOPPING_CART_BADGE}      css=span.shopping_cart_badge
${SHOPPING_CART_LINK}       css=a.shopping_cart_link
${BURGER_MENU}              id=react-burger-menu-btn
${LOGOUT_LINK}              id=logout_sidebar_link


*** Keywords ***
Verify Product Page Loaded
    [Documentation]    Verify that product page is displayed correctly
    Wait Until Page Contains Element    ${PRODUCT_HEADER}    timeout=10s
    Wait Until Page Contains Element    ${PRODUCT_CONTAINER}    timeout=10s
    Page Should Contain Element    ${SHOPPING_CART_LINK}

Get Product Count
    [Documentation]    Get number of products displayed
    ${count}=    Get Element Count    ${PRODUCT_ITEM}
    RETURN    ${count}

Add Product To Cart
    [Documentation]    Add first product to cart
    [Arguments]    ${index}=1
    Click Button    xpath=(//button[contains(text(), 'Add to cart')])[${index}]
    Wait Until Element Is Visible    ${SHOPPING_CART_BADGE}    timeout=5s

Get Cart Item Count
    [Documentation]    Get number of items in cart
    ${count}=    Get Text    ${SHOPPING_CART_BADGE}
    RETURN    ${count}

Go To Cart
    [Documentation]    Navigate to shopping cart
    Click Element    ${SHOPPING_CART_LINK}
    Wait Until Page Contains Element    css=div.cart_list    timeout=10s

Logout
    [Documentation]    Logout from application
    Click Element    ${BURGER_MENU}
    Wait Until Element Is Visible    ${LOGOUT_LINK}    timeout=5s
    Click Element    ${LOGOUT_LINK}
    Wait Until Page Contains Element    id=login-button    timeout=10s
