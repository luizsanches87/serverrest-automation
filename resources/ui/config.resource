*** Settings ***
Documentation     Configurações globais para testes UI
Library           SeleniumLibrary
Library           ../../libraries/ServerestUI.py

*** Variables ***
${BROWSER}               chrome
${FRONT_URL}             https://front.serverest.dev
${DELAY}                 0.5
${ADMIN_EMAIL}           fulano@qa.com
${ADMIN_PASSWORD}        teste
${COMP_USER_EMAIL}       fulanocomprador@qa.com
${COMP_USER_PASSWORD}    teste