*** Settings ***
Resource     ../../base.resource
Variables    ../pages/pesquisa_page.yaml


*** Keywords ***

Fechar Aplicacao
    Close Browser
Acessar Ambiente
    Set Test Variable    ${ambiente}
    New Browser    chromium        headless=False      args=["--start-maximized"]
    New Context    locale=pt-BR    viewport=${None}    timezoneId=America/Sao_Paulo
    New Page       ${pesquisa.${ambiente}.url}


Realizar Pesquisa de Produto
    Fill Text    ${pesquisa.${ambiente}.input_pesquisa}    ${pesquisa.${ambiente}.produto}
    Click        ${pesquisa.${ambiente}.btn_pesquisa}


Validar Produto nos Resultados
    Get Title    contains    ${pesquisa.${ambiente}.produto}

