*** Settings ***
Resource          ../../../resources/api/products.resource
# Suite Setup       Criar Sessão

*** Test Cases ***
Criar produto com sucesso
    ${auth_token}=    Obter Token Admin
    ${product_data}=    Criar Dados Produto Dinâmico
    ${headers}=    Create Dictionary    Authorization=${auth_token}
    ${response}=    POST    ${BASE_URL}/produtos    json=${product_data}    headers=${headers}
    
    Should Be Equal As Integers    201    ${response.status_code}
    Should Be Equal As Strings    ${response.json()["message"]}    Cadastro realizado com sucesso

Criar produto sem autenticação
    ${product_data}=    Criar Dados Produto Dinâmico
    ${response}=    POST    ${BASE_URL}/produtos    json=${product_data}    expected_status=401
    
    Status Should Be    401    ${response}
    Should Be Equal As Strings    ${response.json()["message"]}    Token de acesso ausente, inválido, expirado ou usuário do token não existe mais