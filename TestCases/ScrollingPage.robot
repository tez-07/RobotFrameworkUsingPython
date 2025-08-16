*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${url}          https://www.countries-ofthe-world.com/flags-of-the-world.html
${browser}      chrome

*** Test Cases ***
ScrollingTest
    open browser    ${url}      ${browser}
    maximize browser window

    #execute javascript      window.scrollTo(0,1500)
    #scroll element into view        xpath://img[@src='flags-normal/flag-of-Georgia.png']
    execute javascript      window.scrollTo(0, document.body.scrollHeight)                      #End of the page

    execute javascript      window.scrollTo(0, -document.body.scrollHeight)                      #End of the start

    BuiltIn.sleep       5
    close browser

*** Keywords ***
