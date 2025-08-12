*** Settings ***
Resource          ./config.resource

*** Keywords ***
Criar Dados Produto Dinâmico
    [Documentation]    Cria dados de produto com valores dinâmicos
    ${random_string}=    Generate Random String    5    [LETTERS]
    ${random_price}=    Evaluate    random.randint(10, 1000)    random
    ${random_quantity}=    Evaluate    random.randint(1, 100)    random
    
    ${product_data}=    Create Dictionary
    ...    nome=Produto ${random_string}
    ...    preco=${random_price}
    ...    descricao=Descrição do produto ${random_string}
    ...    quantidade=${random_quantity}
    RETURN    ${product_data}

Obter Token Admin
    [Documentation]    Obtém token de autenticação para usuário admin
    ${user_data}=    Create Dictionary
    ...    email=fulano@qa.com
    ...    password=teste
    ${response}=    POST    ${BASE_URL}/login    json=${user_data}
    RETURN    ${response.json()["authorization"]}