*** Settings ***
Resource          ./config.resource

*** Keywords ***
Criar Dados Usuario Dinamico
    [Documentation]    Cria dados de usuário com valores dinâmicos para evitar conflitos
    ${random_string}=    Generate Random String    8    [LETTERS]
    ${user_data}=    Create Dictionary
    ...    nome=Fulano ${random_string}
    ...    email=${random_string}@qa.com
    ...    password=teste
    ...    administrador=true
    RETURN    ${user_data}

Criar Usuário Para Teste
    [Documentation]    Cria um usuário e retorna seus dados
    ${user_data}=    Criar Dados Usuario Dinamico
    ${response}=    POST    ${BASE_URL}/usuarios    json=${user_data}
    RETURN    ${user_data}