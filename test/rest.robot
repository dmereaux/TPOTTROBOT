*** Settings ***
Documentation     Tests REST du endpoint /rest/montant (authentification basic admin:password).
...               Barème : total < 200 -> montant 30 ; 200 <= total < 500 -> montant 20 ; total >= 500 -> montant 0.
Resource          ../page/rest.resource
Suite Setup       Create API Session



*** Test Cases ***


Total Zéro Devrait Renvoyer 400
    ${response}=    GET On Session    api    /rest/montant    params=total=0.0    expected_status=any
    Should Be Equal As Integers    ${response.status_code}    400

