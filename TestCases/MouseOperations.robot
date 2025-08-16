*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${url}              https://swisnl.github.io/jQuery-contextMenu/demo.html
${browser}          chrome

*** Test Cases ***
MouseOperationTest
    open browser    ${url}  ${browser}
    maximize browser window

    #Right click keyword
    open context menu   //span[@class='context-menu-one btn btn-neutral']
    BuiltIn.sleep       3

    #Double click option
    go to   https://testautomationpractice.blogspot.com/
    maximize browser window
    double click element    //button[contains(text(),'Copy Text')]
    BuiltIn.sleep       3

    #Drag and Drop
    go to   http://www.dhtmlgoodies.com/scripts/drag-drop-custom/demo-drag-drop-3.html
    maximize browser window
    drag and drop   id:box6     id:box104
    BuiltIn.sleep       5

    close browser


*** Keywords ***
