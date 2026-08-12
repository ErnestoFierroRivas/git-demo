*** Settings ***
Documentation    This is some basic info about the whole suite
Library          SeleniumLibrary
Resource         ../Resources/PO/LandingPage.robot
*** Keywords ***
Search for Products
    LandingPage.Load
    LandingPage.Verify Page Loaded
    Input Text                              id=twotabsearchtextbox      Ferrari 458

    Click Button                            xpath=//*[@id="nav-flyout-iss-anchor"]/div[2]/div/div[3]/span[1]/span/input
    #Click Link                            xpath=//*[@id="nav-flyout-iss-anchor"]/div[2]/div/div[3]/span[1]/span/input

    Click Button                            xpath=//*[@id="nav-search-submit-button"]
    Wait Until Page Contains                resultados para "Ferrari 458"

Select Product from Search Results

    Click Element                           xpath=//h2[@aria-label='Rastar Coche RC | Radio Auto a control remoto escala 1/14 Ferrari 458 Special A, modelo de coche de juguete para niños, auto de apertura y cierre automático, rojo']//ancestor::a
    #Click Link                            xpath=//*[@id="a-autoid-1-announce"]
    Wait Until Page Contains                Rastar Coche RC

Add Product to Cart
    Click Button                            id=add-to-cart-button
    Wait Until Page Contains                Agregado al carrito

Begin Checkout
    Click Button                            xpath=//*[@id="sc-buy-box-ptc-button"]/span/input
    #Page Should Contain Element             a-size-medium-plus a-spacing-small
    #Element Text Should Be                  a-size-medium-plus a-spacing-small  Iniciar sesión o crear una cuenta
    Wait Until Page Contains                Iniciar sesión o crear una cuenta