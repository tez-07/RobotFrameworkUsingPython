*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}              https://www.google.com/
${browser}          chrome

*** Test Cases ***
TabbedWindowsTest
    open browser    ${url}      ${browser}
    maximize browser window

    BuiltIn.Sleep       3

    open browser    https://www.bing.com/      firefox
    maximize browser window

    switch browser      1
    ${title1}=      get title
    log to console      ${title1}

    switch browser      2
    ${title2}=      get title
    log to console      ${title2}

    close browser
*** Keywords ***
