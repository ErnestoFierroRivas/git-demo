*** Settings ***
Documentation   This is some basic info about the whole suite
#Library         SeleniumLibrary
Resource        ../Resources/Amazon.robot
Resource        ../Resources/Common.robot

#Suite Setup    Insert Testing Data
Test Setup    Begin Web Test
Test Teardown    End Web Test
#Suite Teardown    Cleanup Testing Data

*** Variables ***


*** Test Cases ***
User can search for products
    [Documentation]    This is some basic info about the test
    [Tags]    Smoke
    Amazon.Search for Products

User must sign in to check out
    [Documentation]  This is some basic info about the test
    [Tags]  Smoke

#    Common.Begin Web Test
    Amazon.Search for Products
    Amazon.Select Product from Search Results
    Amazon.Add Product to Cart
    Amazon.Begin Checkout
#    Common.End Web Test

#*** Keywords ***
#Begin Web Test
#    Open Browser                            about:blank       chrome

#Search for Products
#    Go To                                   http://www.amazon.com
#    Wait Until Page Contains                All
#    Input Text                              id=twotabsearchtextbox      Ferrari 458

#    Click Button                            xpath=//*[@id="nav-flyout-iss-anchor"]/div[2]/div/div[3]/span[1]/span/input
    #Click Link                            xpath=//*[@id="nav-flyout-iss-anchor"]/div[2]/div/div[3]/span[1]/span/input

#    Click Button                            xpath=//*[@id="nav-search-submit-button"]
#    Wait Until Page Contains                resultados para "Ferrari 458"

#Select Product from Search Results

#    Click Element                           xpath=//h2[@aria-label='Rastar Coche RC | Radio Auto a control remoto escala 1/14 Ferrari 458 Special A, modelo de coche de juguete para niños, auto de apertura y cierre automático, rojo']//ancestor::a
    #Click Link                            xpath=//*[@id="a-autoid-1-announce"]
#    Wait Until Page Contains                Rastar Coche RC

#Add Product to Cart
#    Click Button                            id=add-to-cart-button
#    Wait Until Page Contains                Agregado al carrito

#Begin Checkout
#    Click Button                            xpath=//*[@id="sc-buy-box-ptc-button"]/span/input
    #Page Should Contain Element             a-size-medium-plus a-spacing-small
    #Element Text Should Be                  a-size-medium-plus a-spacing-small  Iniciar sesión o crear una cuenta
#    Wait Until Page Contains                Iniciar sesión o crear una cuenta

#End Web Test
#    Close Browser