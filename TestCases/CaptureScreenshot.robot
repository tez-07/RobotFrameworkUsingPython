*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}              https://opensource-demo.orangehrmlive.com/web/index.php/auth/login
${browser}          chrome

*** Test Cases ***
ScreenShotTest
    open browser    ${url}  ${browser}
    maximize browser window

    #input text      name:username        Admin
    #input text      name:password      admin123

    capture element screenshot          xpath://img[@alt='company-branding']                C:/Users/tezgo/PycharmProjects/RobotFramework/logo.png
    capture page screenshot             C:/Users/tezgo/PycharmProjects/RobotFramework/homepage.png

    close browser

*** Keywords ***
