Language: Brazilian Portuguese
*** Settings ***
Resource    Keywords/pesquisa.resource

Test Teardown    Fechar Aplicacao

Test Tags    pesquisa_mobile

*** Test Cases ***
Pesquisa por produto mobile
    [documentation]    Cenário responsável pela pesquisa de produto
    Dado Acessar Ambiente
    Quando Realizar Pesquisa de Produto
    Então Validar Produto nos Resultados


