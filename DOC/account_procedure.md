When the unlogged user validates the 'createAccountForm', it starts the procedure.

1. We check if the email exists ( BE api : isEmailAvailable ? )
    1. yes. It stops the procedure, displaying an informative msg to the user.
    2. no. We can start
2. We record the minimal information set into the genereic DB
    1. user info into the utilisateur table
    2. status_compte = en_attente_validation // label can be null
    3. We launch the :
        verifyEmail procedure
        verifyPhone procedure
        1. KO : fin de la procedure de création de compte ( supprimer le compte )
        2. OK : Continue
3. Le statut du compte passe en valide.
4. On génère un ULID pour le compte
5. On crée le namespace atatché au compte.
6. On crée la BDD attaché au compte.
    1. Schémas
    2. Tables & Périphérics ( Triggers, FK, Procedures ... )
7. On crée les users attachés au compte.
8. Gestion des privilèges attribués aux users

    
