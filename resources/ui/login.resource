*** Settings ***
Resource          ./config.resource

*** Keywords ***
Acessar Página de Login
    Go To    ${FRONT_URL}/login
    Wait Until Page Contains Element    css=input[data-testid='email']    timeout=10s

Preencher Credenciais
    [Arguments]    ${email}    ${password}
    Input Text    css=input[data-testid='email']    ${email}
    Input Password    css=input[data-testid='senha']    ${password}

Clicar em Entrar
    Click Button    css=button[data-testid='entrar']

Verificar Login com Sucesso
    Wait Until Location Is    ${FRONT_URL}/admin/home    timeout=10s
    Element Should Contain   class=lead    Este é seu sistema para administrar seu ecommerce.

Verificar Mensagem de Erro
    [Arguments]    ${expected_message}
    Wait Until Element Is Visible    css=.alert    timeout=10s
    Element Should Contain    css=.alert    ${expected_message}

Abrir Navegador
    Open Browser    ${FRONT_URL}/login    ${BROWSER}
    Maximize Browser Window

Fechar Navegador
    Close All Browsers