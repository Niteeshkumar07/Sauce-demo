*** Settings ***
Library     SeleniumLibrary
Resource    ../../locators/product_catalog_locators.robot

*** Keywords ***
Product Select
    [Arguments]     ${name_product}
#    Wait Until Element Is Visible    ${search}
    Input Text    ${search}    ${name_product}
    Log     Search the product
    Press Keys    ${search}    ENTER
    
    Wait Until Element Is Visible    ${product}
    Click Element    ${product}
    Log    Select the product