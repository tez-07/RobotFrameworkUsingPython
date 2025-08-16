*** Settings ***
Library  SeleniumLibrary

*** Variables ***
${browser}     chrome
${url}      https://demo.nopcommerce.com/

*** Test Cases ***
LoginTest
    open Browser    ${url}  ${browser}
    LoginToApplication
    close browser

*** Keywords ***
LoginToApplication
    click link      xpath://a[@class='ico-login']
    input text      id:Email    hejow26923@percyfx.com
    input text      id:Password     Qwerty@123
    click element   xpath://button[text()='Log in']

