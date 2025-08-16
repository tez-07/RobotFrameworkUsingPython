*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}              https://www.google.com/
${browser}          chrome

*** Test Cases ***
NavigationTest
    open browser    ${url}      ${browser}
    maximize browser window

    ${loc1} =   get location
    log to console      ${loc1}

    go to   https://www.bing.com/
    ${loc2} =   get location
    log to console      ${loc2}

    go back
    ${loc3} =   get location
    log to console      ${loc3}


    close browser
*** Keywords ***
