*** Settings ***
Resource            ../../../resources/api/users.resource
# Suite Setup       Criar Sessão

*** Test Cases ***
Criar usuário com sucesso
    ${user_data}=    Criar Dados Usuario Dinamico
    ${response}=    POST    ${BASE_URL}/usuarios    json=${user_data}
    
    Should Be Equal As Numbers    201    ${response.status_code}
    Should Be Equal As Strings    ${response.json()["message"]}    Cadastro realizado com sucesso

Criar usuário com email já existente
    ${user_data}=    Criar Usuário Para Teste
    ${response}=    POST    ${BASE_URL}/usuarios    json=${user_data}    expected_status=400
    
    Status Should Be    400    ${response}
    Should Be Equal As Strings    ${response.json()["message"]}    Este email já está sendo usado