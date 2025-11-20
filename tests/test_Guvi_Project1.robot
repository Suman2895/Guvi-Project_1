*** Settings ***
Library    SeleniumLibrary

Resource   ../resources/variables.robot
Resource   ../resources/keywords.robot

Resource   ../pages/HomePage.robot
Resource   ../pages/LoginPage.robot
Resource   ../pages/SignupPage.robot
Resource   ../pages/DashboardPage.robot

Test Setup      Open Browser To GUVI
Test Teardown   Close Browser

*** Test Cases ***
Test Case 1: Verify URL
    [Documentation]    Test to verify user can login successfully of GUVI Website.
    Location Should Be    ${HOMEPAGE_URL}

Test Case 2: Verify Title
    [Documentation]     Test to check Title of the Webpage is correct.
    Verify Home Page Title Loaded

Test Case 3: Verify Login Button
    [Documentation]     Test to check Login button is functioned.
    Login Button Should Be Visible

Test Case 4: Verify Sign-Up Button
    [Documentation]     Test to check Sign-up button is functioned.
    SignUp Button Should Be Visible

Test Case 5: Verify Sign-Up Page Functionality
    [Documentation]     Test to verify Sign-up page is functioning properly as per URL.
    Navigate To SignUp
    Verify SignUp Page Loaded

Test Case 6: Login With Valid Credentials
    [Documentation]    Test to verify user can login successfully of GUVI loginpage.
    Navigate To Login
    Login With Credentials   ${VALID_EMAIL}  ${VALID_PASSWORD}
    Dashboard Profile Should Be Visible

Test Case 7: Login With Invalid Credentials
    [Documentation]    Test to verify were user see an Errormessage of GUVI page.
    Navigate To Login
    Login With Credentials    ${INVALID_EMAIL}    ${INVALID_PASSWORD}
    Verify Login Failed

Test Case 8: Verify Menu Items from Navigation Bar
    [Documentation]    User can verify Multiple items in this test.
    Verify List Of Items

Test Case 9: Validate Dobby Assistant Widget
    [Documentation]    Test to verify the Dobby Assistant chatbox.
    Validate Dobby Widget

Test Case 10: Validate Logout
    [Documentation]    Test to verify the Login & Logout Functionality of GUVI webpage.
    Navigate To Login
    Login With Credentials   ${VALID_EMAIL}  ${VALID_PASSWORD}
    Dashboard Profile Should Be Visible
    Signout From Profile