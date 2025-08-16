*** Settings ***
Library  SeleniumLibrary

*** Variables ***

*** Test Cases ***
GetAllLinks
    open browser    https://advantageonlineshopping.com/#/  chrome
    maximize browser window
    ${AllLinksCount}=    Get Element Count    xpath://a
    Log To Console    Total Links Found: ${AllLinksCount}

    @{linkItems}    create list
    FOR ${i}    IN RANGE     1   ${AllLinksCount}
    ${linkText}=     get text xpath:(//a)[${i}]
    log to console  ${linkText}
