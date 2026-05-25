*** Settings ***
Resource     ../../base.resource
Variables    ../pages/pesquisa_page.yaml


*** Keywords ***
Fechar Aplicacao
    Run Keyword And Ignore Error    Capture Page Screenshot
    Run Keyword And Ignore Error    Close Application

Acessar Ambiente

    Set Test Variable    ${ambiente}


    Open Application    ${capabilitiesAndroid.REMOTE_URL}
    ...    platformName=${capabilitiesAndroid.PLATFORM_NAME}
    ...    deviceName=${capabilitiesAndroid.DEVICE_NAME}
    ...    automationName=${capabilitiesAndroid.AUTOMATION_NAME}
    ...    udid=${capabilitiesAndroid.UDID}
    ...    appPackage=com.android.chrome
    ...    appActivity=com.google.android.apps.chrome.Main
    ...    autoGrantPermissions=${capabilitiesAndroid.AUTO_GRANT_PERMISSIONS}
    ...    language=pt
    ...    locale=BR
    ...    goog:chromeOptions=args=--disable-fre
    Fechar Popup Inicial Chrome
    Abrir URL do ambiente


Fechar Popup Privacidade Chrome

    Fechar Popup Se Existir   ${chrome.close_button}

Fechar Popup Inicial Chrome
    Fechar Popup Se Existir    ${chrome.signin_dismiss}
    Fechar Popup Se Existir    ${chrome.more_button}
    Fechar Popup Se Existir    ${chrome.sync_button}


Fechar Popup Notificacao
        Fechar Popup Se Existir    ${chrome.negative_button}   
 

Fechar Popup Se Existir
    [Arguments]    ${locator}

    ${visivel}=    Run Keyword And Return Status
    ...    Wait Until Element Is Visible    ${locator}

    IF    ${visivel}
        Click Element    ${locator}
    END

Fechar Todos os Popups Chrome
    Fechar Popup Privacidade Chrome
    Fechar Popup Notificacao

Abrir URL do ambiente
    Go To Url    ${pesquisa.${ambiente}.url}


Realizar Pesquisa de Produto

    Fechar Todos os Popups Chrome

    Wait Until Element Is Visible    ${pesquisa.${ambiente}.input_pesquisa}
    Click Element                    ${pesquisa.${ambiente}.input_pesquisa}    
    Input Text                       ${pesquisa.${ambiente}.input_pesquisa}    ${pesquisa.${ambiente}.produto}
    Click Element                    ${pesquisa.${ambiente}.btn_pesquisa}


Validar Produto nos Resultados

    Fechar Todos os Popups Chrome
    
    Wait Until Page Contains    ${pesquisa.${ambiente}.produto}
