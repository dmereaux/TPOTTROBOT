*** Settings ***
Documentation     Tests REST du endpoint /rest/montant (authentification basic admin:password).
...               Barème : total < 200 -> montant 30 ; 200 <= total < 500 -> montant 20 ; total >= 500 -> montant 0.
Resource          ../page/rest.resource
Suite Setup       Create API Session



*** Test Cases ***
Montant Pour Un Total De 100 Devrait Égal 30
    [Documentation]    Cas nominal : total inférieur à 200.
    ${montant}=    Requête Montant    100.0
    Should Be Equal As Numbers    ${montant}   30.0


Total Zéro Devrait Renvoyer 400
    ${response}=    GET On Session    api    /rest/montant    params=total=0.0    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    400

Vérifier Barème Par Tranches
    [Documentation]    Le montant dépend de tranches de total : < 200, < 500, >= 500.
    [Template]    Le Montant Pour Un Total Devrait Être
    10.0      30.0
    150.0     30.0
    199.0     30.0
    200.0     20.0
    250.0     20.0
    499.0     20.0
    500.0     0.0
    5000.0    0.0

*** Keywords ***
Le Montant Pour Un Total Devrait Être
    [Arguments]    ${total}    ${montant_attendu}
    ${montant}=    Requête Montant    ${total}
    Should Be Equal As Numbers   ${montant}    ${montant_attendu}    msg=total=${total}
