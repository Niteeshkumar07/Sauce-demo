*** Settings ***
Resource    ../../resource/pages/login_page.robot
Resource    ../../resource/common_resources.robot
Resource    ../../resource/pages/product_catalog_page.robot
Resource    ../../resource/pages/cart_page.robot
Resource    ../../resource/pages/checkout_page.robot

Suite Setup     Load Environment
Test Setup  Open Application
Test Teardown   Close Application

*** Test Cases ***
TC03 Product Catalog

    Login to the application    ${EMAIL}       ${PASSWORD}
    Product Select      Jacket
    Add to cart
    Check out the product

    Sleep    5s
