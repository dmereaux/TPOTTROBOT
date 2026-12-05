*** Settings ***
Documentation     Tests REST du endpoint /rest/montant (authentification basic admin:password).
...               Barème : total < 200 -> montant 30 ; 200 <= total < 500 -> montant 20 ; total >= 500 -> montant 0.
Library           RequestsLibrary

*** Variables ***
${BASE_URL}       http://localhost:8080/TPOTT2026-1.0-SNAPSHOT

*** Keywords ***
Create API Session
    @{auth}=    Create List    admin    password
    Create Session    api    ${BASE_URL}    auth=${auth}
# creer une session sans authentification pour tester l'accès refusé
# créer un mot cle pour la requête montant avec authentification
# créer un mot cle pour la requête montant sans authentification
 

