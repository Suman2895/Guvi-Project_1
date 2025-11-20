*** Settings ***
Library    SeleniumLibrary
Resource   ../resources/variables.robot
Resource   ../resources/keywords.robot

*** Variables ***
${EMAIL_FIELD}      css=#email
${PASSWORD_FIELD}   css=#password
${SUBMIT_BTN}       css=#login-btn
${ERROR_MSG}        //div[contains(text(),"Incorrect Email or Password")]

*** Keywords ***
Navigate To Login
    Click Element     ${LOGIN_BTN}

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input text  ${EMAIL_FIELD}    ${username}
    Input text  ${PASSWORD_FIELD}   ${password}
    Click Element    ${SUBMIT_BTN}

Verify Login Failed
    Wait Until Page Contains Element   ${ERROR_MSG}
