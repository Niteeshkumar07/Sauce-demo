*** Settings ***
Library     SeleniumLibrary
Resource    ../../locators/add_to_cart_locators.robot
Resource    ../../locators/checkout_locators.robot

*** Keywords ***
Add to cart
    Click Element    ${add_cart}
    Log    Click to the add to cart

    Sleep    5s

    Reload Page

    Click Element    ${cart_bucket}
    Log    Click to the cart bucket

    Wait Until Element Is Visible    ${click_check_out_btn}
