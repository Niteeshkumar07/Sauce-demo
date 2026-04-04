*** Settings ***
Resource    ../resource/common_resources.robot
Library  DataDriver  ../testdata/login_credentials_sauce_demo.xlsx  sheet_name=Sheet1

Test Setup  Open Application    https://www.saucedemo.com/
Test Teardown   Close Application
Task Template   Login to application using excel

*** Variables ***
${USERNAME}     id=user-name
${PASSWORD}     id=password
${LOGINBUTTON}      id=login-button

*** Test Cases ***
Excel Data Driven Testing   ${user_creds}   ${pass_creds}
    [Documentation]     This test performs data driven testing from excel
    [Tags]  data_driven

*** Keywords ***
Login to application using excel
    [Arguments]     ${user_creds}   ${pass_creds}
    Login to application    ${user_creds}    ${pass_creds}

Login to application
    [Arguments]     ${name}     ${passkey}
    Input Text    ${USERNAME}    ${name}
    Input Text    ${PASSWORD}    ${passkey}
    Sleep    3s
    Click Button    ${LOGINBUTTON}
    Sleep    3s


#pabot --processes 4 --testlevelsplit -d reports tests/test_datadriven_loginpage.robot
