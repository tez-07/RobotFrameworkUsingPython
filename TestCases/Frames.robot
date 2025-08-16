*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${url}          https://ui.vision/demo/webtest/frames/
${browser}      chrome

*** Test Cases ***
Framestest
    open browser    ${url}  ${browser}
    maximize browser window

    #Selecting Iframe
    #If there is no name/id, then xpath should be used for the element search
    select frame    xpath://frame[@src="frame_1.html"]
    input text      name:mytext1        Frame1
    unselect frame
    BuiltIn.sleep       3

    select frame    xpath://frame[@src="frame_2.html"]
    input text      name:mytext2        Frame2
    unselect frame
    BuiltIn.sleep       3

    select frame    xpath://frame[@src="frame_3.html"]
    input text      name:mytext3        Frame3
    unselect frame
    BuiltIn.sleep       3

    close browser
*** Keywords ***
