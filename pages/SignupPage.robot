*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/variables.robot

*** Keywords ***
Navigate To SignUp
    Click Element    ${SIGNUP_BTN}

Verify SignUp Page Loaded
    Location Should Be    ${SIGNUP_PAGE_URL}