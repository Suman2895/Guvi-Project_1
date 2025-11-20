*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Open Browser To GUVI
    Open Browser    ${HOMEPAGE_URL}    ${BROWSER}
    Maximize Browser Window