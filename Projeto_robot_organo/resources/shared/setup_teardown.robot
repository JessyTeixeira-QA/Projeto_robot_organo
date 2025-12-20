*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${CAMPO_NOME}    id=form-nome

*** Keywords ***
Dado que eu acesse o Organo
    # Usamos 'chrome' que irá tentar usar o Chromium que acabamos de instalar
    Open Browser    http://localhost:3001/    chrome
    Maximize Browser Window
    
    Wait Until Page Contains Element    ${CAMPO_NOME}    timeout=15s

Fechar o navegador
    Close Browser