*** Settings ***
Resource          ../../../resources/ui/login.resource
Test Setup        Abrir Navegador
Test Teardown     Fechar Navegador

*** Test Cases ***
Login válido com credenciais corretas
    Acessar Página de Login
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_PASSWORD}
    Clicar em Entrar
    Verificar Login com Sucesso

Login inválido com credenciais incorretas
    Acessar Página de Login
    Preencher Credenciais    email@invalido.com    senhainvalida
    Clicar em Entrar
    Verificar Mensagem de Erro    Email e/ou senha inválidos