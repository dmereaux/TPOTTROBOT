*** Settings ***
Resource    ../page/TPComplet.resource
Test Setup    Ouvrir TPComplet
Test Teardown    Close Browser
*** Test Cases ***
Test recherche avec saisie
    Saisir recherche jean
    Verifier nombre de résultat: Nombre de resultats: 2 items 
    Verifier nombre produits recherche égal à 2
    Verifier nom produit recherche contient jean
Test liste produits
    Afficher liste produits
    Verifier nombre produits égal à 5
    Verifier message Nombre de resultats: 5 items
    selectionner produit à cocher par Jeans
    ${total}=  Calculer total
    Should Be Equal As Strings  ${total}  Total Price: 39.99    