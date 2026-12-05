*** Settings ***
Resource    ../page/TPComplet.resource
Test Setup    Ouvrir TPComplet
Test Teardown    Close Browser
*** Test Cases ***

Test liste produits
    Afficher liste produits
    Verifier titre page Liste des produits
    Verifier nombre produits égal à 5
