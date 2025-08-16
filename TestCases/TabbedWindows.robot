*** Settings ***
Library     SeleniumLibrary

*** Variables ***
${url}              https://demo.automationtesting.in/Windows.html
${browser}          chrome

*** Test Cases ***
TabbedWindowsTest
    open browser    ${url}      ${browser}
    maximize browser window

    #clicking the button opens a new window
    click element   xpath://a[@href='http://www.selenium.dev']//button[@class='btn btn-info'][normalize-space()='click']

    #switch to the newly opened window  || SWITCH BETWEEN MULTIPLE TABS
    switch window   title: Selenium

    click element   xpath://span[text()='Projects']
    BuiltIn.Sleep   3

    close browser
*** Keywords ***
