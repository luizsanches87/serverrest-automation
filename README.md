# ServeRest Automation Project

Projeto de automação de testes para a aplicação ServeRest cobrindo APIs e UI.

## Pré-requisitos

- Python 3.8+
- Selenium
- Requests
- Node.js (para algumas dependências opcionais)
- Webdriver Chrome ou Firefox instalado

## Instalação

1. Clone o repositório
2. Crie um virtualenv: `python -m venv venv`
3. Ative o virtualenv:
   - Windows: `venv\Scripts\activate`
   - Linux/Mac: `source venv/bin/activate`
4. Instale as dependências: `pip install -r requirements.txt`

## Executando os testes

### Testes de API
`robot -d results/api tests/api/`

### Testes de UI
`robot -d results/ui tests/ui/`

### Gerando relatórios
Os relatórios são gerados automaticamente na pasta `results/`

## Configuração

Edite os arquivos em `resources/` para configurar:
- Credenciais de teste
- URLs base
- Configurações de browser