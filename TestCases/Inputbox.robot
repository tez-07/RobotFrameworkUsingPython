*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${browser}  chrome
${url}      https://demo.nopcommerce.com/

*** Test Cases ***
TestingInputBox
    open browser    ${url}  ${browser}
    maximize browser window
    title should be     nopCommerce demo store. Home page title
    click element       xpath://a[@class='ico-login']
    ${"email_txt"}        set variable    id:Email        #creating an variable for validation

    element should be visible       ${"email_txt"}
    element should be enabled       ${"email_txt"}

    input text      ${"email_txt"}    hejow26923@percyfx.com
    clear element text          ${"email_txt"}
    close browser

*** Keywords ***
