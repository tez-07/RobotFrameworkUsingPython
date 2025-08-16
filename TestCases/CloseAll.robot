*** Settings ***
Library         SeleniumLibrary

*** Variables ***
${browser}      chrome
${url}          https://demowebshop.tricentis.com/register

*** Test Cases ***
MyTestCase
    open browser        ${url}      ${browser}
    maximize browser window

    open browser        https://chatgpt.com/c/6890d350-351c-8325-a8d4-44b728bbcc5c      chrome

    #close browser
    close all browsers
*** Keywords ***
