*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${browser}  chrome
${url}      https://demowebshop.tricentis.com/register

*** Test Cases ***
RegisterTest
    open browser    ${url}      ${browser}
    maximize browser window

    set selenium implicit wait  10seconds

    select radio button      Gender     M
    input text          id:FirstName1    Yohan              #no such element, but with implicit wait, it will wait till 10sec
    input text          id:LastName     Joseph
    input text          id:Email        hejow26923@percyfx.com
    input text          id:Password     Qwerty@123
    input text          id:ConfirmPassword      Qwerty@123

    close browser

*** Keywords ***
