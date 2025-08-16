*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${browser}      chrome
${url}          https://testautomationpractice.blogspot.com/

*** Test Cases ***
AlertTest
    open browser        ${url}      ${browser}
    click element       xpath://button[text()='Simple Alert']
    Builtin.sleep       5
    #handle alert        accept
    #handle alert        dismiss
    #handle alert        leave
    alert should be present     I am an alert box!

    close browser

*** Keywords ***
