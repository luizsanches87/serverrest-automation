*** Settings ***
Resource          ../../../resources/ui/products.resource
Test Setup        Realizar Login e Acessar Produtos
Test Teardown     Fechar Navegador

*** Test Cases ***
Fluxo completo de compra de um produto
    Adicionar Produto a Lista
    Adicionar Produto ao Carrinho
    Acessar Carrinho
    # Finalizar Compra
    # Verificar Mensagem de Sucesso    Compra realizada com sucesso!