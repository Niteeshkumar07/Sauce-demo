*** Settings ***
Library     SeleniumLibrary
Resource    ../../locators/checkout_locators.robot

*** Keywords ***
Check out the product

    Click Element    ${click_check_out_btn}
    Log    Product Page Top Check out button
    
    Wait Until Element Is Visible    ${click_check_out}

    Click Element    ${click_check_out}
    Log    Cart Check Out
