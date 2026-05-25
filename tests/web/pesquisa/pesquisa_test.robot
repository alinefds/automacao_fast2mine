Language: Brazilian Portuguese
*** Settings ***
Resource    keywords/pesquisa.resource

Test Teardown    Fechar Aplicacao

Test Tags    pesquisa_web

*** Test Cases ***
Pesquisa por produto web
    [documentation]    Cenário responsável pela pesquisa de produto
    Dado Acessar Ambiente
    Quando Realizar Pesquisa de Produto
    Então Validar Produto nos Resultados


