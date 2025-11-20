*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${DROPDOWN_ICON}       css=#dropdown_title
${DASHBOARD_PROFILE}   //a[contains(text(),"My Profile")]
${LOGOUT_BTN}          //div[contains(text(),"Sign Out")]

*** Keywords ***
Dashboard Profile Should Be Visible
    Wait Until Page Contains Element    ${DROPDOWN_ICON}
    Click Element   ${DROPDOWN_ICON}
    Page Should Contain Element    ${DASHBOARD_PROFILE}

Signout From Profile
    Click Element    ${LOGOUT_BTN}