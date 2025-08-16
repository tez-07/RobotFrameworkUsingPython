*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${url}          http://newtours.demoaut.com
${browser}      chrome

*** Test Cases ***
TC1
    launchBrowser                                                   #UserdefinedKeyword with No arguments
    input text      xpath://input[@name='userName']     mercury
    input text      xpath://input[@name='password']     mercury

    close browser

*** Keywords ***
launchBrowser
    open browser    ${url}      ${browser}
    maximize browser window