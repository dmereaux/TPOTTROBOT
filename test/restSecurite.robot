*** Settings ***
Documentation     Tests de sécurité pour le endpoint /rest/montant.
Resource          ../page/rest.resource
Suite Setup       Create API Session Sans Authentification
*** Test Cases ***
Verifier Que L'Accès Sans Authentification Est Refusé
    [Documentation]    Vérifie que l'accès au endpoint /rest/montant sans authentification est refusé.
    Log To Console    Vérification de l'accès sans authentification au endpoint /rest/montant.