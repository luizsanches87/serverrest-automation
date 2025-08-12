*** Settings ***
Resource          ./config.resource
Resource          ./login.resource

*** Keywords ***
Realizar Login e Acessar Produtos
    Abrir Navegador
    Acessar Página de Login
    Preencher Credenciais    ${COMP_USER_EMAIL}    ${COMP_USER_PASSWORD}
    Clicar em Entrar
    Wait Until Location Is    ${FRONT_URL}/home    timeout=10s

Adicionar Produto a Lista
    @{products}=    Get WebElements    class=card-body
    Click Element    xpath=//button[contains(text(),'Adicionar a lista')]
    Wait Until Location Is    ${FRONT_URL}/minhaListaDeProdutos    timeout=5s

Adicionar Produto ao Carrinho
    Click Element    xpath=//button[contains(text(),'Adicionar no carrinho')]
    
Acessar Carrinho
    Wait Until Location Is    ${FRONT_URL}/carrinho    timeout=5s

Abrir Navegador
    Open Browser    ${FRONT_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${DELAY}