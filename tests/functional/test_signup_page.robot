*** Settings ***
Resource    ../../resource/pages/sign_up_page.robot
Resource    ../../resource/common_resources.robot

Suite Setup     Load Environment
Test Setup  Open Application
Test Teardown   Close Application


*** Test Cases ***
TC01 Register User
    [Documentation]     check if the user is able to register
    [Tags]  functional

    Sign Up To The Application    ${FIRST_NAME}    ${LAST_NAME}    ${EMAIL}    ${PASSWORD}

    Sleep    10s