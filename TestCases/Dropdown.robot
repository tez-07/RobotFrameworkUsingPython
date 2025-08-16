*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${browser}  chrome
${url}      https://www.letskodeit.com/practice

*** Test Cases ***
DropdownTest
    open browser    ${url}      ${browser}
    maxiBuiltIn.Sleep   5mize browser window

    #dropdown syntax with 3 different options
    select from list by label       carselect       BMW
    BuiltIn.Sleep   5
    select from list by value       carselect       honda
    BuiltIn.Sleep   5
    select from list by index       carselect       1
    BuiltIn.Sleep   5


    #Selecting multiple options from list
    select from list by label       multiple-select-example     Apple
    select from list by label       multiple-select-example     Orange

    close browser

*** Keywords ***
