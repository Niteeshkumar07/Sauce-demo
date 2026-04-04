*** Settings ***
Library  SeleniumLibrary
Library     ../config/env_loader.py
*** Variables ***
${BROWSER}      chrome
${ENV}      qa

*** Keywords ***
Load Environment
    Load Env    ${ENV}

    ${BASE_URL}=    Get Env    BASEURL
    ${FIRST_NAME}=  Get Env    FIRST_NAME
    ${LAST_NAME}=   Get Env    LAST_NAME
    ${EMAIL}=   Get Env    EMAIL
    ${PASSWORD}=    Get Env    PASSWORD

    Set Global Variable    ${BASE_URL}
    Set Global Variable    ${FIRST_NAME}
    Set Global Variable    ${LAST_NAME}
    Set Global Variable    ${EMAIL}
    Set Global Variable    ${PASSWORD}

Open Application
    [Documentation]     Opens the application
    [Arguments]     ${url}
#    Open Browser    ${BASE_URL}      ${BROWSER}
    Open Browser    ${url}      ${BROWSER}
    Maximize Browser Window

Close Application
    Close All Browsers

