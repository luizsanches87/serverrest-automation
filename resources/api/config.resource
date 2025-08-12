*** Settings ***
Documentation     Configurações globais para os testes
Library           RequestsLibrary
Library           OperatingSystem
Library           Collections
Library           String
Library           ../../libraries/ServerestAPI.py

*** Variables ***
${BASE_URL}       https://serverest.dev