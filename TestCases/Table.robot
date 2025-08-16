*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}          https://testautomationpractice.blogspot.com/
${browser}      chrome

*** Test Cases ***
TableValidations
    open browser    ${url}  ${browser}
    maximize browser window

    ${rows}=    Get Element Count    xpath://table[@name='BookTable']//tr
    ${cols}=    Get element count    xpath://table[@name='BookTable']//tbody//tr[1]//th

    log to console  ${rows}
    log to console  ${cols}

    ${data}=    get text    xpath://table[@name='BookTable']//tbody//tr[5]//td[3]
    log to console  ${data}


    table column should contain    xpath://table[@name='BookTable']    2   Author       #xpath     colnumber   name
    table row should contain       xpath://table[@name='BookTable']    4   Learn JS     #xpath     colnumber   name

    table cell should contain       xpath://table[@name='BookTable']    6   3   JAVA    #xpath  col row name
    table header should contain     xpath://table[@name='BookTable']    BookName

    close browser