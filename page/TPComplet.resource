*** Settings ***
Library   SeleniumLibrary   #implicit_wait=5
*** Variables ***
${URL}   http://localhost:8080/TPOTT2026-1.0-SNAPSHOT/home
${NAVIGATEUR}     FF
# page accueil
${LOC_SAISIE}  //*[@id="item"]
${LOC_BOUTON_RECHERCHE}  //*[@id="Recherche"]/form/button
${LOC_BOUTON_LISTE}  //*[@id="ListProduits"]/form/button
# page liste produits
${LOC_TITRE}  //h2
${LOC_LISTE_PRODUITS}  //*[@id="clothingTable"]
${LOC_CASE_A_COCHER}  class=clothingCheckbox
${LOC_TABLE_PRODUITS}  //*[@id="clothingTable"]
${LOC_LISTE_NOM_PRODUIT}  //*[@id="clothingTable"]//tr/td[2]
${LOC_BOUTON_CALCULER}  //button
${LOC_TOTAL}  //*[@id="totalPrice"]
${LOC_MSG}  //*[@id="nb"]
# page resultats recherche
${LOC_TITRE_RECHERCHE}  //h2
${LOC_LISTE_PRODUITS_RECHERCHE}  //*[@id="table"]
${LOC_LISTE_NOM_PRODUIT_RECHERCHE}  //*[@id="table"]//tr/td[2]
${LOC_MSG_RECHERCHE}  //*[@id="nb"]

*** Keywords ***
Ouvrir TPComplet
   Open Browser  ${URL}  ${NAVIGATEUR}    
# Keywords pour la page accueil 
Saisir recherche ${saisie}
    Input Text  ${LOC_SAISIE}  ${saisie}
    Click Element  ${LOC_BOUTON_RECHERCHE}
    verifier titre page Resultat de la recherche
verifier titre page ${titre}
    Element Text Should Be  ${LOC_TITRE}  ${titre}
Afficher liste produits
    Click Element  ${LOC_BOUTON_LISTE}
    verifier titre page Liste des produits
# Keywords pour la page liste produits
Verifier nombre produits égal à ${nb} 
    Element Should Be Visible  ${LOC_LISTE_PRODUITS}
    @{liste_produits}=  Get WebElements  ${LOC_LISTE_NOM_PRODUIT}
    ${nb_produits}=  Get Length  ${liste_produits}
    Should Be Equal As Integers  ${nb_produits}  ${nb}
 selectionner produit à cocher par ${nom}
    Element Should Be Visible  ${LOC_LISTE_PRODUITS}
    @{liste_produits}=  Get WebElements  ${LOC_LISTE_NOM_PRODUIT}
    ${nb_produits}=  Get Length  ${liste_produits}
    FOR  ${i}   IN RANGE  1  ${nb_produits}+1  
        ${nom_produit}=  Get Table Cell  ${LOC_TABLE_PRODUITS}  ${i}  3
        Run Keyword If  '${nom_produit}' == '${nom}'  Click Element  ${LOC_LISTE_PRODUITS}//tr[${i}]/td[1]/input[@type='checkbox']
    END
Calculer total
    Click Element  ${LOC_BOUTON_CALCULER}
    ${total}=  Get Text  ${LOC_TOTAL}
    RETURN  ${total}

Verifier message ${msg}
    Element Text Should Be  ${LOC_MSG}  ${msg}

# keywords pour la page resultats recherche
verifier titre page Resultats de la recherche
    Element Text Should Be  ${LOC_TITRE_RECHERCHE}  Resultats de la recherche
Verifier nombre produits recherche égal à ${nb}
    Element Should Be Visible  ${LOC_LISTE_PRODUITS_RECHERCHE}
    @{liste_produits}=  Get WebElements  ${LOC_LISTE_NOM_PRODUIT_RECHERCHE}
    ${nb_produits}=  Get Length  ${liste_produits}
    Should Be Equal As Integers  ${nb_produits}  ${nb}
Verifier nom produit recherche contient ${nom}
    @{liste_nom}=  Get WebElements  ${LOC_LISTE_NOM_PRODUIT_RECHERCHE}
    FOR  ${i}  IN  @{liste_nom}
        ${nom_produit}=  Get Text  ${i}
        Run Keyword If  '${nom_produit}' == '${nom}'  Log  Produit trouvé : ${nom_produit}
    END
Verifier nombre de résultat: ${msg}
    Element Text Should Be  ${LOC_MSG_RECHERCHE}  ${msg} 






