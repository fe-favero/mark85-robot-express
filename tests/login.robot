*** Settings ***
Documentation        Cenários de autenticação do usuário

Library        Collections
Resource        ../resources/base.resource

Test Setup        Start Session
Test Teardown     Take Screenshot
Library    OperatingSystem

*** Test Cases ***
Deve poder logar com um usuário pré-cadastrado

    ${user}    Create Dictionary
    ...    name=Fernando Dias
    ...    email=ffvero2004@hotmail.com.br
    ...    password=pwd123

    Remove user from database   ${user}[email]
    Insert user from database   ${user}

    Submit login from           ${user}
    User should be logged in    ${user}[name]

Não deve logar com senha inválida

    ${user}    Create Dictionary
    ...    name=Steve Woz
    ...    email=woz@apple.com
    ...    password=123456

    Remove user from database   ${user}[email]
    Insert user from database   ${user}

    Set To Dictionary    ${user}        password=abc123

    Submit login from           ${user}
    Notice should be            Ocorreu um erro ao fazer login, verifique suas credenciais.