*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${browser}  chrome
${url}      https://demowebshop.tricentis.com/register

*** Test Cases ***
RegisterTest
    open browser    ${url}      ${browser}
    maximize browser window

    ${time}=    get selenium timeout
    log to console      ${time}                 #print the initial/default time set for wait
    set selenium timeout    10seconds           #set the time we want to set

    wait until page contains    Registration    #wait till 10seconds and fail,because there is no registration the page

    select radio button      Gender     M
    input text          id:FirstName    Yohan
    input text          id:LastName     Joseph
    input text          id:Email        hejow26923@percyfx.com
    input text          id:Password     Qwerty@123
    input text          id:ConfirmPassword      Qwerty@123

    close browser

*** Keywords ***
