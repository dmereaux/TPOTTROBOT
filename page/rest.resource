*** Settings ***
Documentation     Tests REST du endpoint /rest/montant (authentification basic admin:password).
...               Barème : total < 200 -> montant 30 ; 200 <= total < 500 -> montant 20 ; total >= 500 -> montant 0.
Library           RequestsLibrary

*** Variables ***
${BASE_URL}       http://localhost:8080/TPOTT2026-1.0-SNAPSHOT

*** Keywords ***
Create API Session
    ${auth}=    Evaluate    ('admin', 'password')
    Create Session    api    ${BASE_URL}    auth=${auth}

Create API Session Sans Authentification
    Create Session    api_sans_auth    ${BASE_URL}

Requête Montant
    [Arguments]    ${total}
    ${response}=    GET On Session    api    /rest/montant    params=total=${total}  expected_status=200
    RETURN    ${response.json()["montant"]}  
Requête Montant Sans Authentification
    [Arguments]    ${total}
    ${response}=    GET On Session    api_sans_auth    /rest/montant    params=total=${total}  expected_status=401

