*** Settings ***
Resource    ../../resource/pages/login_page.robot
Resource    ../../resource/common_resources.robot

Suite Setup     Load Environment
Test Setup  Open Application
Test Teardown   Close Application

*** Test Cases ***
TC02 Login User
    Login to the application    ${EMAIL}       ${PASSWORD}
    
    Sleep    10s