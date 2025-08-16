*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${browser}      chrome
${url}          https://www.letskodeit.com/practice

*** Test Cases ***
RadioButtonCheck
    open browser    ${url}  ${browser}
    maximize browser window
    set selenium speed  2seconds

    #Selecting radiobuttons
    select radio button     cars         benz

    #selecting checkbox
    select check box        bmw

    close browser

*** Keywords ***
