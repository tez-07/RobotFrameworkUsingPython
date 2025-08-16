*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${browser}  chrome
${url}      https://demowebshop.tricentis.com/register

*** Test Cases ***
RegisterTest
    open browser    ${url}      ${browser}
    maximize browser window

    #Setting selenium speed time
    #Speed showing before the execution of the setting the speed
    ${speed}=   get selenium speed
    log to console      ${speed}
    set selenium speed  2 seconds                #Every statement delay time is 3seconds

    select radio button      Gender     M
    input text          id:FirstName    Yohan
    input text          id:LastName     Joseph
    input text          id:Email        hejow26923@percyfx.com
    input text          id:Password     Qwerty@123
    input text          id:ConfirmPassword      Qwerty@123

    #Setting selenium speed time
    #Speed showing after the execution of the setting the speed
    ${speed}=   get selenium speed
    log to console      ${speed}
    close browser

*** Keywords ***
