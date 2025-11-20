*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${LOGIN_BTN}      css=#login-btn
${SIGNUP_BTN}     //a[text()="Sign up"]
${COURSES_MENU}   //a[contains(text(),"Courses")]
${LIVE_MENU}      //p[contains(text(),"LIVE Classes")]
${PRACTICE_MENU}  //p[contains(text(),"Practice")]
${CHAT_ICON}      //span[@id="zs_fl_close"]
${IFRAME_DOBBY}   //iframe[@id="siq_chatwindow"]
${DOBBY_WIDGET}   //div[contains(text(),"Dobby")]

*** Keywords ***
Verify Home Page Title Loaded
    Title Should Be    HCL GUVI | Learn to code in your native language

Login Button Should Be Visible
    Page Should Contain Element  ${LOGIN_BTN}
    Element Should Be Enabled    ${LOGIN_BTN}

SignUp Button Should Be Visible
    Element Should Be Visible    ${SIGNUP_BTN}
    Element Should Be Enabled    ${SIGNUP_BTN}

Verify List Of Items
    Page Should Contain Element    ${COURSES_MENU}
    Page Should Contain Element    ${LIVE_MENU}
    Page Should Contain Element    ${PRACTICE_MENU}

Validate Dobby Widget
    Wait Until Page Contains Element    ${CHAT_ICON}
    Click Element     ${CHAT_ICON}
    Select Frame      ${IFRAME_DOBBY}
    Wait Until Page Contains Element    ${DOBBY_WIDGET}
    Unselect Frame