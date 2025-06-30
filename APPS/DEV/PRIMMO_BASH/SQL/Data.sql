-- TODO 
	-- DML : SITUATION LOCATIVE A DATE
		-- selectionner les chambres libres
		-- selectionner les chambres louées
	-- DML : selectionner le revenu généré par un LOCATAIRE ( loyer mensuel / total, prov. charges mensuelles / totales )
	-- DML : selectionner le revenu généré pour une CHAMBRE ( loyer mensuel / total, prov. charges mensuelles / totales )
	-- DML calculer les revenus pour une période donnée


SET search_path TO primmo_bash_dev, public;

TRUNCATE bien RESTART identity cascade;
TRUNCATE actif RESTART identity cascade;
TRUNCATE personas RESTART identity cascade;
TRUNCATE location RESTART identity cascade;
TRUNCATE charges RESTART identity cascade;
TRUNCATE REGULARISATION RESTART identity CASCADE ;
TRUNCATE LIGNE_REGULARISATION RESTART identity cascade;
-- TRUNCATE regularisation_statut RESTART identity CASCADE ;
-- TRUNCATE ligne_regularisation_type RESTART identity CASCADE ;


\set quittance_tpl `cat ../Files/templates/quittance_fichier.md`
\set quittance_email_tpl `cat ../Files/templates/quittance_email.md`
\set assurance_email_alerte_tpl `cat ../Files/templates/assurance_attestation-relance_email_alerte.md`
\set assurance_email_perime_tpl `cat ../Files/templates/assurance_attestation-relance_email_perime.md`
\set assurance_email_default_tpl `cat ../Files/templates/assurance_attestation-relance_email_default.md`


-- BIEN
INSERT INTO bien ( label, surface_totale, mise_en_service, teom, config, note ) VALUES 
( 'Montlouis Maison', 200, '01-12-2023', 911, hstore( 
	ARRAY[ ['charges_obligatoires', '1,2,3'], 
			[ 'propriete_adresse', '30 rue du Maréchal Foch, N°7, 37 270 Montlouis sur Loire' ],
			[ 'bailleur_adresse', '30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire'], 
			[ 'bailleur_denomination_sociale', 'Mr Yannick Le Tallec' ],
			[ 'quittance_lieux', 'Montlouis sur Loire' ],
			[ 'quittance_tpl', :'quittance_tpl' ],
			[ 'quittance_email_tpl', :'quittance_email_tpl' ],
			[ 'assurance_email_alerte_tpl', :'assurance_email_alerte_tpl' ],
			[ 'assurance_email_perime_tpl', :'assurance_email_perime_tpl' ],
			[ 'assurance_email_default_tpl', :'assurance_email_default_tpl' ]
		] ), 
'Colocation de 7 chambres' ),
( 'Montlouis Atelier', 180, '01-07-2022', NULL, hstore( 
	ARRAY[ [ 'propriete_adresse', '30 rue du Maréchal Foch, 37 270 Montlouis sur Loire' ],
			[ 'bailleur_adresse', '30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire'],
			[ 'bailleur_denomination_sociale', 'Mr Yannick Le Tallec' ],
			[ 'quittance_lieux', 'Montlouis sur Loire' ],
			[ 'quittance_tpl', :'quittance_tpl' ],
			[ 'quittance_email_tpl', :'quittance_email_tpl' ],
			[ 'assurance_email_alerte_tpl', :'assurance_email_alerte_tpl' ],
			[ 'assurance_email_perime_tpl', :'assurance_email_perime_tpl' ],
			[ 'assurance_email_default_tpl', :'assurance_email_default_tpl' ]
		] ),
'Ensemble de 6 studios découpés dans ancien atelier' ),
( 'Saint Gaultier', 180, '01-07-2022', NULL, hstore( 
	ARRAY[ [ 'propriete_adresse', '38 rue Grande, 36 800 Saint Gaultier' ],
			[ 'bailleur_adresse', '30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire'],
			[ 'bailleur_denomination_sociale', 'Mr Yannick Le Tallec' ],
			[ 'quittance_lieux', 'Saint Gaultier' ],
			[ 'quittance_tpl', :'quittance_tpl' ],
			[ 'quittance_email_tpl', :'quittance_email_tpl' ],
			[ 'assurance_email_alerte_tpl', :'assurance_email_alerte_tpl' ],
			[ 'assurance_email_perime_tpl', :'assurance_email_perime_tpl' ],
			[ 'assurance_email_default_tpl', :'assurance_email_default_tpl' ]
		] ),
'Ensemble de logements ( 2 garages, 6 apartements, 2 commerces et réserve de croissance en comble de 125m2 environs.' ),
( 'Thouars', 180, '01-05-2021', NULL, hstore( 
	ARRAY[ [ 'propriete_adresse', '25 bis rue de la Porte au µPRévost, 79 100 Thouars' ],
			[ 'bailleur_adresse', '30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire'],
			[ 'bailleur_denomination_sociale', 'SCI Kolenmen. Gérant : Mr Yannick Le Tallec' ],
			[ 'quittance_lieux', 'Thouars' ],
			[ 'quittance_tpl', :'quittance_tpl' ],
			[ 'quittance_email_tpl', :'quittance_email_tpl' ],
			[ 'assurance_email_alerte_tpl', :'assurance_email_alerte_tpl' ],
			[ 'assurance_email_perime_tpl', :'assurance_email_perime_tpl' ],
			[ 'assurance_email_default_tpl', :'assurance_email_default_tpl' ]
		] ),
'Ensemble de 2 apartements ( RDC : studio 29 m2, Et : Duplex : 63 m2 ). Cave en sous sol.' );


-- ACTIF
/*
 * 
 INSERT INTO primmo_bash_dev.actif ( id, label, fk_bien, surface, note ) VALUES 
( 1, 'Chambre 1', 1, 20, 'La plus grande ( + confort, - prix ( non bloquant )). Au RDC ( facile d''accès ), proche porte entrée. Atout charme ( sol travertin, grande cheminée ornementale, mobilier qualitatif. Nég : prix, proche PE. ',
( 2, 'Chambre 2', 1, 16, 'Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Jolie Cheminée. Murs finition vynile. Nég : sous escalier.',
( 3, 'Chambre 3', 1, 14, 'Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Niche avec bureau intégré. Vue jardin. Nég : Collée SDB + cloison ch4',
( 4, 'Chambre 4', 1, 14, 'Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Sous bassement mûr en pierre. Vue jardin. Nég : cloison ch3'),
( 5, 'Chambre 5', 1, 10, 'La plus petite. 2nd Et. Accès partagée avec 3 chambres. Charme : sous rampant. Grand rangement. Idéal petit budget / étudiant ( calme, prix ) / pied à terre. Nég : ?' ),
( 6, 'Chambre 6', 1, 18, 'Taille moyenne. 2nd Et. Accès partagée avec 3 chambres. Charme : sous rampant partiel, volumes intéressant, rangement, belle vue dégagée en hauteur, Nég : ?'  ),
( 7, 'Chambre 7', 1, 19, '' );
*/
-- début 1
INSERT INTO actif ( label, fk_bien, surface, est_a_assurer, adresse, note ) VALUES 
( 'Chambre 1', 1, 20, TRUE, '30 rue du Maréchal Foch, N°7, Chambre 1, 37 270 Montlouis sur Loire', 'La plus grande ( + confort, - prix ( non bloquant )). Au RDC ( facile d''accès ), proche porte entrée. Atout charme ( sol travertin, grande cheminée ornementale, mobilier qualitatif. Nég : prix, proche PE. ') ,
( 'Chambre 2', 1, 16, TRUE, '30 rue du Maréchal Foch, N°7, Chambre 2, 37 270 Montlouis sur Loire', 'Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Jolie Cheminée. Murs finition vynile. Nég : sous escalier.' ),
( 'Chambre 3', 1, 14, TRUE, '30 rue du Maréchal Foch, N°7, Chambre 3, 37 270 Montlouis sur Loire', 'Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Niche avec bureau intégré. Vue jardin. Nég : Collée SDB + cloison ch4 + odeur imprégnée.' ),
( 'Chambre 4', 1, 14, TRUE, '30 rue du Maréchal Foch, N°7, Chambre 4, 37 270 Montlouis sur Loire', 'Taille moyenne. 1er Et. Accès partagée avec 3 chambres. Charme : sol parquet rustique. Sous bassement mûr en pierre. Vue jardin. Nég : cloison ch3' ) ,
( 'Chambre 5', 1, 10, TRUE, '30 rue du Maréchal Foch, N°7, Chambre 5, 37 270 Montlouis sur Loire', 'La plus petite. 2nd Et. Accès partagée avec 3 chambres. Charme : sous rampant. Grand rangement. Idéal petit budget / étudiant ( calme, prix ) / pied à terre. Nég : ?' ),
( 'Chambre 6', 1, 18, TRUE, '30 rue du Maréchal Foch, N°7, Chambre 6, 37 270 Montlouis sur Loire', 'Taille moyenne. 2nd Et. Accès partagée avec 3 chambres. Charme : sous rampant partiel, volumes intéressant, rangement, belle vue dégagée en hauteur, Nég : ?'  ),
( 'Chambre 7', 1, 19, TRUE, '30 rue du Maréchal Foch, N°7, Chambre 7, 37 270 Montlouis sur Loire', 'Grande chambre sous les combles. Rangement Nombreux. Velux.' ),
( 'Studio 1', 2, 38, TRUE, '28 bis rue du Maréchal Foch, Studio 1, 37 270 Montlouis sur Loire', 'RAS' ),
( 'Studio 2', 2, 30, TRUE, '28 bis rue du Maréchal Foch, Studio 2, 37 270 Montlouis sur Loire', '06/2025 : Fenetres à changer à la prochaîne relocation. Dont vasistas SDB. SDB sur vide sanitaire ( puisard ? ). S''y trouve une pompe eau grise, jamais servie ( raccordement passe par la SDB : tuyeau PVC 100mm. ). SDB : Pas d''humidité au plafond, mais équipements métallisés oxydés ( du à la nature froide de la matière. ). Inter SDB HS > Applique avec intérupteur.' ),
( 'Studio 3', 2, 20, TRUE, '30 rue du Maréchal Foch, Studio 3, 37 270 Montlouis sur Loire', 'PHOTOS A FAIRE !!! Refait à neuf, fenêtre, coffre, sdb, cuisine, au 01/05/2025. Suite locataire UDAF.' ),
( 'Studio 4', 2, 20, TRUE, '30 rue du Maréchal Foch, Studio 4, 37 270 Montlouis sur Loire', 'Changer les fenêtres ?' ),
( 'Studio 5', 2, 28, TRUE, '30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire', 'Changer les fenêtres ?' ),
( 'Studio 6', 2, 22, TRUE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Local Technique', 1, 20, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Réserve Personnelle', 1, 15, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Cave Maison', 1, 35, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Cave Maison ( sous rue )', 1, 35, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Cave ( sous Studio 5 )', 2, 35, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Local Commun RDC', 1, 35, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Local Commun 1er', 1, 35, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Entrée Commune ( 28bis )', 2, 6, FALSE, '28 bis rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Extérieur ( arrière )', 2, 500, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Extérieur ( côté rue )', 2, 100, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Dépendance Cheminée', 2, 20, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Dépendance Jardin', 2, 20, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', 'Réserve Materiaux & stockage outillage jardin' );

-- début 13
INSERT INTO actif ( label, fk_bien, surface, est_a_assurer, adresse, note ) VALUES 
( 'Appt 1', 3, 35, TRUE, '38 rue Grande, Apt 1, 36 800 Saint Gaultier', 'T2 - 1er logement situé sous les combles, côté jardin. Combles ayant servies d''atelier' ),
( 'Appt 2', 3, 43, TRUE, '38 rue Grande, Apt 2, 36 800 Saint Gaultier', 'T2 - Dans la tour, au premier palier.' ),
( 'Appt B', 3, 29, TRUE, '38 rue Grande, Apt B, 36 800 Saint Gaultier', 'T1 - Ex projet Air B''n''B. Situé au dessus de l''ancienne bouquinerie' ),
( 'Appt 3', 3, 36, TRUE, '38 rue Grande, Apt 3, 36 800 Saint Gaultier', 'DUPLEX. Dans la tour, au premier palier.' ),
( 'Appt 4', 3, 36, TRUE, '38 rue Grande, Apt 4, 36 800 Saint Gaultier', 'Au RDC, dans le bâtiment côté jardin.' ),
( 'Appt 6', 3, 40, TRUE, '38 rue Grande, Apt 6, 36 800 Saint Gaultier', 'T3 - 1er logement situé sous les combles, côté jardin. Combles ayant servies d''atelier' ),
( 'Commerce 1', 3, 36, TRUE, '38 rue Grande, MMA, 36 800 Saint Gaultier', 'MMA ...' ),
( 'Commerce 2', 3, 30, TRUE, '36 rue Grande 36 800 Saint Gaultier', 'Ex bouquinerie. Située au 36 rue Grande ...' ),
( 'Garage 1', 3, 20, FALSE, 'rue du centre, Garage 1, 36 800 Saint Gaultier', '' ),
( 'Garage 2', 3, 20, FALSE,'rue du centre, Garage 2, 36 800 Saint Gaultier', '' ),
( 'Grande Comble', 3, 100, FALSE, '', 'Potentiel.' ),
( 'Petite Comble', 3, 100, FALSE, '', 'Potentiel. Actuellement Atelier.' ),
( 'Petit Cellier', 3, 30, FALSE, '', 'Potentiel. Sous Appt 6. Réserve locataire Appt 4.' ),
( 'Grand Cellier', 3, 50, FALSE, '', 'Potentiel. Sous Appt 1. Réserve locataire Appt 4.' ),
( 'Local Commun Tour', 3, 35, FALSE, '', 'Code cadenas 364 ou 483' ),
( 'Entrée Principale ( couloir )', 3, 20, FALSE, '', '' ),
( 'Entrée Secondaire ( couloir )', 3, 15, FALSE, '', '' ),
( 'Cour', 3, 35, FALSE, '', '' ),
( 'Cave', 3, 200, FALSE, '', '' ),
( 'WC pied de Tour', 3, 8, FALSE, '', 'Sur fosse principale' ),
( 'Dégagement pied de Tour', 3, 2, FALSE, '', 'Sur fosse principale' );


INSERT INTO actif ( label, fk_bien, surface, est_a_assurer, adresse, note ) VALUES 
( 'Studio RDC', 4, 29, TRUE, '', 'RDC.' ),
( 'Duplex 1er', 4, 60, TRUE, '', 'Duplex...' ),
( 'Cave', 4, 30, FALSE, '', 'Emplacement Chauffe Eau, apprt RDC. Arrivée d''eau + compteurs divisionnaires. Dépot pour outillage. Espace stockage possible mais accès difficile.');


INSERT INTO actif ( label, fk_bien, surface, est_a_assurer, adresse, note ) VALUES 
( 'Cuisine', 1, 20, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'WC RDC', 1, 20, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Salon', 1, 20, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Buanderie', 1, 80, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'SDB Douche', 1, 5, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'SDB Baignoire', 1, 12, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' );


-- PERSONAS ( locataire ) :: REAL DATA
INSERT INTO personas ( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Melle', DEFAULT, 'Slasheuse. Travail dans un restaurant et pour l''église. Niveau Master en réseau info & étude en cours de théologie.', 'Celena', 'Silvera', DEFAULT, 'soojinren11@gmail.com', DEFAULT, DEFAULT, '' ),
( 'Mr', DEFAULT, 'Employé de vigne. Aides avec le FSL ( ou FSA )', 'Jerôme', 'Renard', DEFAULT, 'fox037@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Origine Thouarsais. Salarié automobile ( Assistance Pneumatique Mobile )', 'Mathéo', 'Menguy', DEFAULT, 'math.menguy49@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Employé Mc Do. Matrixé Mc Do', 'Yohan', 'Dion', DEFAULT, 'yohan.dion46@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Apprenti Veto. Père Syndicaliste ( caricature ). Mère Infirmière Fonction Publique. Ennui DPE ? Clause de renoncement signée.', 'Anthonin', 'Pigné', DEFAULT, 'pigne.antonin@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Gérant Pizzeria Crousty ( à Montlouis ). Pour salarié ...', 'Tavarez', 'El Farisse', DEFAULT, 'el.rachid60@hotmail.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Salarié Menuiserie. Départ pour logement social ( Touraine Habitat ).', 'Stéphane', 'Bernardini', DEFAULT, 's.bernardini99@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Chti. Apprenti Industrie Pharmaceutique ( terme Galénique ! ). Cadeaux au proprio, à l''ancienne. Départ & reconversion dans la gendarmerie.', 'Aldrick', 'Blot', DEFAULT, 'aldrick.blot@hotmail.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Premier logement. Arrivé en formation dév web. Arrêt puis travail en restauration. Volonté ouverture de bar, mais financement KO. Bifurcation vers back-office assurance à Amboise.', 'Jessy', 'Vacher-Rouget', DEFAULT, 'jessy.vacher@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Aide à emménager ( erreur ). Personne sale et malodorante. Coach Pongiste ( club la ville aux dame ). FDP.', 'Didier', 'Launay', DEFAULT, 'didping@orange.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Sous tutelle de l''UDAF 37', 'Johny', 'Gallois', DEFAULT, 'pbouchekioua@udaf37.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Cavalier. Près de ses sous.', 'Yohan', 'Quantin', DEFAULT, 'yohan85.quentin@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Arrivée employée LIDL. Dossier fragile. Chèques avance. Forcage cammion devant la porte....', 'Marie', 'Lucas', DEFAULT, '', DEFAULT, DEFAULT, '');


INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, loyer_mensuel_hc, montant_caution, provision_charge_mensuelle, montant_caution_restituee, note ) VALUES 
( 1, 10, DEFAULT, '[2025-05-07,]'::daterange, 360, 360, 20, NULL, 'Logement nueuf à l''entrée.' ),
( 2, 13, DEFAULT, '[2024-01-11,]'::daterange, 370, 370, 15, NULL, '' ),
( 3, 11, DEFAULT, '[2025-02-26,]'::daterange, 360, 360, 20, NULL, 'Fume à l''intérieur ?' ),
( 4, 11, DEFAULT, '[2024-03-15,2025-02-18]'::daterange, 355, 355, 15, 80, 'Caution en partie conservée.Insuffisances Ménage. Détecteur fumé changé. Nettoyage tapis.' ),
( 5, 8, DEFAULT, '[2023-09-16,]'::daterange, 455, 455, 15, NULL, '' ),
( 6, 11, DEFAULT, '[2023-06-03,2024-02-28]'::daterange, 335, 335, 15, 335, '' ),
( 7, 12, DEFAULT, '[2021-12-15,2022-03-22]'::daterange, 415, 415, 15, 415, '' ),
( 8, 8, DEFAULT, '[2022-08-20,2023-08-26]'::daterange, 435, 435, 15, 435, 'Reprise divers meuble SDB & entrée.' ),
( 9, 9, DEFAULT, '[2022-05-15,2025-05-31]'::daterange, 385, 385, 15, 100, '' ),
( 10, 13, DEFAULT, '[2021-07-08,2023-12-30]'::daterange, 335, 335, 15, 0, 'Clash serieux au mment de l''EDLS. Mais pas d''adresse pour le retour de caution ( 150 € prévu ). Insuffisances Ménage. Rideau Velux & Store fenêtre à changer.' ),
( 11, 10, DEFAULT, '[2021-07-19,2024-05-31]'::daterange, 310, 310, 15, 0, 'Logement rendu détruit. Refait intégralement ( 9000 € avance trésorerie ! ). UDAF = MAFIA Institutionnelle.' ),
( 12, 9, DEFAULT, '[2021-07-10,2022-05-07]'::daterange, 380, 380, 15, 280, 'Sortie houleuse. Insuffisance ménage classiques + siphon douche bouché par le ménage du locataire.' ),
( 13, 8, DEFAULT, '[2021-09-03,2022-07-07]'::daterange, 435, 435, 15, 0, 'Situation OK jusqu''à arrivée petit ami. Gitan sorti de prison, pour des faits assez sérieux. Traffic de drogue. Fête. ... Dialogue impossible.' );


INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 1, '2025-05-09', '[2025-05-09,2025-12-28]', DEFAULT, '', 'Crédit Agricole', '' ),
( 2, '2024-08-01', '[2024-01-13,2025-03-31]', DEFAULT, '', 'Macif', '' ),
( 2, '2025-05-22', '[2025-04-01,]', '2025-04-04', '', 'Macif', '' ),
--( 3, '2025-05-09', '[2025-05-09,2025-12-28]', '', 'Crédit Agricole', '' ),
( 4, '2024-03-13', '[2024-03-15,2024-12-31]', DEFAULT, '', 'MatMut', '' ),
( 5, '2023-09-16', '[2023-09-17,2024-09-17]', DEFAULT, '', 'Lemonade', '' ),
( 5, '2025-05-22', '[2024-09-17,2025-09-16]', DEFAULT, '', 'Lemonade', '' ),
( 6, '2023-06-05', '[2023-06-05,2024-06-04]', DEFAULT, '', 'Acheel', '' ),
( 7, '2021-12-18', '[2021-12-15,2022-04-01]', DEFAULT, '', 'Macif', '' ),
( 9, '2022-02-25', '[2022-06-01,2022-12-31]', DEFAULT, '', 'MatMut', '' ),
( 9, '2023-10-22', '[2023-10-22,2023-12-31]', DEFAULT, '', 'MatMut', '' ),
( 10, '2021-07-06', '[2021-07-08,2022-07-01]', DEFAULT, '', 'Banque Populaire ( Val de France )', '' ),
( 11, '2022-12-06', '[2022-07-19,2023-07-19]', DEFAULT, '', 'Crédit Mutuel', '' ),
( 11, '2021-07-13', '[2021-07-19,2022-07-19]', DEFAULT, '', 'Crédit Mutuel', '' ),
( 13, '2021-08-18', '[2021-08-28,2022-08-27]', DEFAULT, '', 'Allianz', '' );



-- debut à 14
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Melle', DEFAULT, 'Educatrice spé avec la mairie. Ultra égoiste. Obèse. Boulet( te )!', 'Lorada', 'Pichon', DEFAULT, 'lorada1pichon@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Petit Homme. Salarié menuiserie. PB alccolémie. ', 'Billy', 'Banc', DEFAULT, 'darksopra@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Grand, Costaud, Golgoth, voix très douce et genre signe astrologique poisson.', 'Florentin', 'Hucault', DEFAULT, 'florentinhucault95@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Africain. Religieux catholique pratiquant. Démon incarné. Ingénieur Informatique ( CapGemini )', 'Gaetan', 'Abessolo', DEFAULT, 'gaetan.abessolo@wabtec.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Salarié Auchan. Gay. Exigent, maniaque.', 'Vincent', 'Marida', DEFAULT, 'vincentmaridat9@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Bon gars. Costaud. Très gentil. Travailleur. Equilibré. Force Tranquille.', 'Denis', 'Rognat', DEFAULT, 'rognatdenis@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Technicien de maintenance electro / info. Alcoolique, à la rue à l''entrée.', 'Remi', 'Nallet', DEFAULT, 'r.nallet8@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Guadeloupéen adopté. Education remarquable. DJ, sportif, beau spécimen. Employé de vigne.', 'Brice', 'Rostal', DEFAULT, 'brice.rosta@yahoo.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Italien, gentil, rêveur, ancien employé CAF. Arrivée de PAris pour calme et emploi en centre d''appel.', 'Bernardo', 'Perrini', DEFAULT, 'parrinibernardo@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Black. Toxicomane. Religieuse pratiquante catholique. Arrivée en situation d''urgence : pb ancien job, et ancienne coloc.', 'Lucie', 'Beya', DEFAULT, 'luciebeya.athenza@gmail.com', DEFAULT, DEFAULT, 'Conflit de Valeur. Abus de confiance envers sa caution. Pas d''attestation d''assurance, malgrè moultes relances ... Abandon, mais motif légitime et sérieux pour une fin de bail / congé prématuré ( Autre option, activer l''engagement de la caution ( première à ce jour )). Ne fonctionne qu''hors cadre. Toxicomane et menteuse. Personne dangereuse, pour elle même principalement.   '),
( 'Mr', DEFAULT, 'Africain. Bonne personne. Slasheur. Serveur Restau Geuleton / Etude Logistique. Honnête, aime régler en éspèce.', 'Chris', 'Boulou', DEFAULT, 'wilmailkrisboulou@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Jeune femme du crue. Intègre la coloc suite séparation ( lesbos ) et vente maison. Parcours commercial difficile. Horaire, RDV, retours difficiles à cadrer. Gentille. Aime l''équipe, sa bande de copain. Fille simpl & saine.', 'Noémie', 'Bourdeau-Venault', DEFAULT, 'noemiebourdeau.v@gmail.com', DEFAULT, DEFAULT, '');


INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, loyer_mensuel_hc, montant_caution, provision_charge_mensuelle, montant_caution_restituee, note ) VALUES 
( 14, 2, DEFAULT, '[2023-12-12,2024-02-24]'::daterange, 340, 680, 30, 0, '+200 € Facturé virtuellement pour parquet rayé. Régul de charges.' ),
( 15, 1, DEFAULT, '[2023-12-11, 2024-03-31]', 450, 900, 30, 0, 'Parti sans prévenir. Clef déposé ds BAL. 1 mois pris sur la caution & le reste déduits pour la régul de charges.' ),
( 16, 4, DEFAULT, '[2024-02-03, 2024-06-06]', 340, 680, 340, 0, 'PB humidité. Conditions météo spécifiques ( vent & pluie orienté sur le pignon de la chambre. Fissue présente et bouchée depuis. Régul de charges.' ),
( 17, 3, DEFAULT, '[2024-02-03, 2024-08-26]', 330, 660, 30, 0, 'Parti sans prévenir. Pertes ( 1 mois de loyer + charges hiver ).' ),  
( 18, 2, DEFAULT, '[2024-04-06,]'::daterange, 340, 680, 50, NULL, 'Locataire exemplaire. 1 régul de charge déjà effectuée. Minorée.' ),  
( 19, 6, DEFAULT, '[2024-05-01,]'::daterange, 300, 600, 50, NULL, 'Locataire exemplaire.1 régul de charge déjà effectuée. Minorée.' ),  
( 20, 4, DEFAULT,  '[2024-10-07,2025-03-13]'::daterange, 340, 680, 50, 0, 'PB relationnel. Invente des pb ( bruit dans les murs ). Déni des remarques des autres. Plusieurs départ à cause de son attitude. Caution réglée en plusieurs fois. Locataire compliqué. Déformation pro. Remarques techniques. Se plaint souvent. Gros nettoyage au départ : murs noirs et odeurs. + charges.' ),
( 21, 5, DEFAULT, '[2024-10-26,2025-02-10]'::daterange, 280, 560, 50, 100, 'Locataire exemplaire. Absent la plupart du temps.' ),  
( 22, 3, DEFAULT, '[2024-11-01,2025-03-08]'::daterange, 340, 680, 50, 150, 'Locataire exemplaire. Déménagé pour une autre coloc à ML, à cause de Mr Nallet.' ),   
( 23, 1, DEFAULT,  '[2025-02-01,]'::daterange, 400, 800, 50, NULL, 'Locataire menteuese. Pas d''attestation d''assurance. Absente la plupart du temps.' ),  
( 24, 5, DEFAULT, '[2025-02-14,]'::daterange, 280, 560, 50, NULL, 'Locataire exemplaire.' ),  
( 25, 4, DEFAULT, '[2025-06-01,]'::daterange, 280, 560, 50, NULL, 'Locataire exemplaire. PB odeur detecté dans la chambre. 1ere solution : achat deodorant... Efficacité à voir dans la durée.' ); 
 

INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 14, '2023-12-15', '[2023-12-14,2024-12-14]', DEFAULT, '', 'CIC', '' ),
( 15, '2023-12-13', '[2023-12-14,2024-12-14]', DEFAULT, '', 'Lemonade', '' ),
( 16, '2024-02-19', '[2024-02-03,2025-03-02]', DEFAULT, '', 'Crédit Mutuel', '' ),
( 18, '2024-04-03', '[2024-04-06,]', '2024-04-03', '', 'MAIF', '' ),
( 18, '2025-05-22', '[2025-01-01,]', '2024-04-03', '', 'MAIF', '' ),
( 19, '2024-04-22', '[2024-04-23,2025-04-22]', DEFAULT, '', 'Direct Assurance', '' ),
( 19, '2024-11-26', '[2024-11-26,2025-12-31]', DEFAULT, '', 'Banque Populaire', '' ),
( 20, '2024-10-07', '[2024-10-23,2025-09-10]', DEFAULT, '', 'GMF', '' ),
( 21, '2024-10-07', '[2024-10-28,2025-10-27]', DEFAULT, '', 'GMF', '' ),
( 22, '2024-10-24', '[2024-10-28,2025-10-27]', DEFAULT, '', 'Cardiff IARD', '' ),
( 24, '2025-02-24', '[2025-02-24,2026-02-23]', DEFAULT, '', 'Allianz', '' ), -- boulou
( 25, '2025-05-19', '[2025-05-30,2026-04-30]', DEFAULT, '', 'Thélem', '' );

-- début : 26
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Présent dans les murs. Toxicoman, kassos.', 'Adrien', 'Thomas', DEFAULT, 'annunaki49300@free.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Origine aristo / particule. Apprenti, étudiant ?', 'Etienne', 'Du Fay de Choisinet', DEFAULT, 'edufaydechoisinet@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Fille simplette. Employée Burger King. Parent simple. 2h pour remplir l''acte de cautionnement.', 'Chloé', 'Guérin', DEFAULT, 'c.guerin338@laposte.net', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Etudiante IFSI. Fille Jeune, simple et très sexy.', 'Laurene', 'Devaux', DEFAULT, 'marc.devaux0412@orange.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Père de 3 garçons. Employé en menuiserie ( aimait son ancien employeur ).', 'Johny', 'Dubien', DEFAULT, 'dubienjohnny4@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Etudiante en criminologie ( Forensic ) ou Biologie criminelle.', 'Mathilde', 'Champagne', DEFAULT, 'm.champagne2002@gmail.com', DEFAULT, DEFAULT, '');

INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, loyer_mensuel_hc, montant_caution, provision_charge_mensuelle, montant_caution_restituee, note ) VALUES 
( 26, 48, DEFAULT, '[2019-08-01,2022-06-30]'::daterange, 405, 405, 10, 0, 'Impayés. Huissier. Jugement Tribunal Bressuire. Ordonnace d''expulsion. Dette annulée. Pas de dégradation.' ),
( 27, 47, DEFAULT, '[2021-09-05,2022-07-09]'::daterange, 275, 290, 15, 200, 'Bon locataire.  Maman caution' ),
( 28, 47, DEFAULT, '[2022-07-19,2024-07-17]'::daterange, 295, 295, 15, 150, 'Bon locataire.  Papa caution' ),
( 29, 47, DEFAULT, '[2020-08-31,2021-09-04]'::daterange, 275, 275, 15, 275, 'Bonne locataire.  Maman caution' ),
( 30, 48, DEFAULT, '[2023-05-11,]'::daterange, 435, 450, 15, NULL, 'Bon locataire. Beau Père Garant.' ),
( 31, 47, DEFAULT, '[2024-09-07,]'::daterange, 335, 335, 15, NULL, 'Bonne locataire. Père Garant.' );

INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 27, '2021-09-06', '[2021-09-06,2022-09-04]', DEFAULT, '', 'Mutuelle de Poitiers Assurance', '' ),
( 28, '2022-07-18', '[2022-07-21,2023-07-01]', DEFAULT, '', 'AXA', '' ),
( 29, '2022-07-18', '[2022-07-21,2023-07-01]', DEFAULT, '', 'Macif', '' ),
( 30, '2023-05-10', '[2023-05-10,2024-02-01]', DEFAULT, '', 'GMF', '' ),
( 30, '2025-02-27', '[2025-02-27,2026-03-05]', DEFAULT, '', 'Crédit Agricole', '' ),
( 31, '2024-09-07', '[2024-09-07,]', '2024-09-07', '', 'MACIF', '' );


-- debut 32
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Apprenti Metallurgie à St G. Originaire de Descartes ?', 'Vivien', 'Gaillard', DEFAULT, 'vivien.gaillard07@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Salariée EHPAD Argenton. Souhaite intégrer celui de St Gaultier.', 'Selma', 'Pirot', DEFAULT, 'selmapirot53@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mme', DEFAULT, 'Voisine Rue du centre. En départ vers Tunisie ( maghreb ). Mignonne.', 'Laurence', 'Leva', DEFAULT, '', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Maire de St. G. Voisin rue du centre. Vendeur important de pièces détachées moto.', 'Bruno', 'Chartier', DEFAULT, '', DEFAULT, DEFAULT, ''),
( 'Sté', DEFAULT, 'Entrepreneur. Dirige la sté Event37. Ex patron de la guinguette de Montbazon. Constructeur de maison.', '', 'CORTE', DEFAULT, 'contact@events37.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Black. Gorille. Entrepreneur bâtiment. Chef Equipe Alpha. Décédé dau pays dans un investissement sur optimisé, sous qualitatif qui s''est effondré.', 'Abdelaziz', 'Zimmaro', DEFAULT, '', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Kassos. Toxicomane. Ancien maître chien. Dans les murs. Ecorchés de la vie. Gentil bougre.', 'Gérard', 'Lecroq', DEFAULT, '', DEFAULT, DEFAULT, ''),
( 'Mme', DEFAULT, 'Salariée EHPAD ST. Gaultier. Gauchiste de base.', 'Erika', 'Santax Seve de Jardin', DEFAULT, 'boem@live.fr', DEFAULT, DEFAULT, ''),
( 'Sté', DEFAULT, 'Antenne du groupe MMA détenu par Mme Murielle Maréchal. Tenu par sa fille Charlotte.', 'Guy Meunier', 'MMA', DEFAULT, 'murielle.marechal@mma.fr', DEFAULT, DEFAULT, '');


INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, loyer_mensuel_hc, montant_caution, provision_charge_mensuelle, montant_caution_restituee, note ) VALUES 
( 32, 27, DEFAULT, '[2024-07-27,]'::daterange, 360, 360, 30, NULL, 'Elec Fournie : +50€ ( total : 440 € )' ),
( 33, 28, DEFAULT, '[2025-02-27,]'::daterange, 320, 320, 15, NULL, 'Elec Fournie : +65€ ( total : 400 € )' ),
( 34, 34, DEFAULT, '[2024-12-01,]'::daterange, 41.25, 50, 0, NULL, 'Paiement annuel.' ),
( 35, 35, DEFAULT, '[2024-11-21,]'::daterange, 41.60, 50, 0, NULL, '' ),
( 36, 35, DEFAULT, '[2023-12-01,2024-11-01]'::daterange, 45.80, 50, 0, NULL, 'Garage pour stockage matériels de construction. Projet maison bois au lac d''Eguzon.' ),
( 37, 34, DEFAULT, '[2023-11-02,2024-11-20]'::daterange, 45.80, 50, 0, NULL, 'Garage pour stockage matériel recup de chantier. Niveau déchets. Rien à récupérer.' ),
( 38, 30, DEFAULT, '[2014-10-08,]'::daterange, 250, 250, 10, NULL, 'Appartement ravagé.' ),
( 39, 26, DEFAULT, '[2016-06-01,]'::daterange, 259, 259, 20, NULL, 'SDB refaite à neuf 11/2023. VMC ajoutée 02/2024 - cuisine & sdb.' ),
( 40, 32, DEFAULT, '[1991-12-17,]'::daterange, 250, 250, 17.14, NULL, 'Bail Commercial. Rénov des WC RDC Tourelle pour eux.' );


INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, adresse_assuree, emetteur, note ) VALUES 
( 32, '2025-05-22', '[2024-10-01,2025-09-30]', '', 'AXA', '' ),
( 33, '2025-02-28', '[2025-02-28,2026-02-01]', '', 'AXA', '' ),
( 38, '2021-07-06', '[2021-07-06,2022-07-01]', '', 'Filiassur', '' ),
( 38, '2025-01-03', '[2025-02-01,2026-01-31]', '', 'La Banque Postale Assurance', '' ),
( 39, '2023-11-20', '[2023-06-01,2024-06-01]', '', 'MMA', '' ),
( 39, '2025-06-05', '[2025-06-01,2026-06-01]', '', 'MMA', '' ),
( 40, '2025-06-23', '[2025-01-01,2026-12-31]', '', 'MMA', 'MMA Pro-PME' );;


-- disable trigger all / bugs in neon cloud... triggers seems to be auto added to users table / security / performance issues ... ?
ALTER TABLE charges DISABLE TRIGGER ALL;


-- CHARGES :: REAL DATA
    -- EAU : pas / peu de variation saisonnière. Linéaire au nombre d''occupant. Fractionnable. Donc moyenne basée sur les factures est OK
INSERT INTO charges ( fk_type_charge, fk_bien, fk_location, date_emission, periode, montant, note, file_name ) VALUES 
( 1, 1, null, '2023-11-21', '[2022-10-04, 2023-08-22)', 98.30, 'réelle', NULL ),
--( 1, 1, null, '2024-05-10', '[2023-08-22, 2024-03-31)', 100.72, 'estimative', NULL ),
--( 1, 1, null, '2024-11-18', '[2023-08-22, 2024-09-16]', 427.08, 'réelle', NULL ),
( 1, 1, null, '2024-05-10', '[2023-08-22, 2024-09-16)', 527.80, 'relle', NULL),
( 1, 1, null, '2025-05-09', '[2024-09-16, 2025-03-31]', 155.05, 'estimative', NULL );
   
    
   -- GAZ : pas / Saisonnalité forte. Linéaire au nombre d''occupant. Fractionnable. Donc moyenne basée sur les factures est OK.
   -- TODO : FIX SOME FILE UNLOADING. All seems ISO ( rights : 755 / size ~120 k < 4To / lo_compat_mode : ON, is it good ? /  ) But lasts files fails to load
INSERT INTO charges ( fk_type_charge, fk_bien, date_emission, periode, montant, file_name, note ) VALUES 
( 2, 1, '2023-12-15', '[2023-11-04, 2023-12-04)', 246.17, 'Energie - a4J3W000000mxaW.pdf', '' ),
( 2, 1, '2024-01-15', '[2023-12-04, 2024-01-04)', 395.72, 'Energie - a4J3W000000ndor.pdf', '' ),
( 2, 1, '2024-02-15', '[2024-01-04, 2024-02-04)', 532.75, 'Energie - a4J3W0000015CCJ.pdf', '' ),
( 2, 1, '2024-03-15', '[2024-02-04, 2024-03-04)', 373.25, 'Energie - a4J3W0000015w3z.pdf', '' ),
( 2, 1, '2024-04-15', '[2024-03-04, 2024-04-04)', 273.27, 'Energie - a4J3W0000016gLB.pdf', '' ),
( 2, 1, '2024-05-15', '[2024-04-04, 2024-05-04)', 197.25, 'Energie - a4J3W000000alry.pdf', '' ),
( 2, 1, '2024-06-15', '[2024-05-04, 2024-06-04)', 113.11, 'Energie - a4J3W000000bUh9.pdf', '' ),
( 2, 1, '2024-07-15', '[2024-06-04, 2024-07-04)', 65.65, 'Energie - a4JSm000000DfOo.pdf', '' ),
( 2, 1, '2024-08-15', '[2024-07-04, 2024-08-04)', 48.94, 'Energie - a4JSm000000PAig.pdf', '' ),
( 2, 1, '2024-09-15', '[2024-08-04, 2024-09-04)', 46.00, 'Energie - a4JSm000000c0H4.pdf', '' ),
( 2, 1, '2024-10-15', '[2024-09-04, 2024-10-04)', 83.49, 'Energie - a4JSm000000oku8.pdf', '' ),
( 2, 1, '2024-11-15', '[2024-10-04, 2024-11-04)', 196.94, 'Energie - a4JSm0000010dqT.pdf', '' ),
( 2, 1, '2024-12-15', '[2024-11-04, 2024-12-04)', 426.63, 'Energie - a4JSm000001ECyZ.pdf', '' ),
( 2, 1, '2025-01-15', '[2024-12-04, 2025-01-04)', 600.11, 'Energie - a4JSm000001UZpP.pdf', '' ),
( 2, 1, '2025-02-15', '[2025-01-04, 2025-02-04)', 731.59, 'Energie - a4JSm000001jNhi.pdf', '' ),
( 2, 1, '2025-03-15', '[2025-02-04, 2025-03-04)', 557.73, 'Energie - a4JSm000001wlr1.pdf', '' ),
( 2, 1, '2025-04-15', '[2025-03-04, 2025-04-04)', 372.41, 'Energie - a4JSm0000028Phh.pdf', '' ),
( 2, 1, '2025-05-15', '[2025-04-04, 2025-05-04)', 145.52, 'Energie - a4JSm000002KVJZ.pdf', '' ),
( 2, 1, '2025-06-15', '[2025-05-04, 2025-06-04)', 100.79, 'Energie - a4JSm000002U2o7.pdf', '' );

/*------------------------   	
   	( 2, '2025-02-15', '[2025-01-04, 2025-02-04)', 731.59, NULL, 'Energie - a4JSm000001jNhi.pdf' ),
   	( 2, '2025-03-15', '[2025-02-04, 2025-03-04)', 557.73, NULL, 'Energie - a4JSm000001wlr1.pdf' );
*/
   
-- ELEC
INSERT INTO charges ( fk_type_charge, fk_bien, date_emission, periode, montant, file_name  ) VALUES 
( 3, 1, '2023-12-07', '[2023-10-07, 2023-12-06)', 75.03, NULL ),
( 3, 1, '2024-02-07', '[2023-12-06, 2024-02-06)', 124.08, NULL ),
( 3, 1, '2024-04-07', '[2024-02-06, 2024-04-06)', 188.48, NULL ),
( 3, 1, '2024-06-07', '[2024-04-06, 2024-06-06)', 167.86, NULL ),
( 3, 1, '2024-08-07', '[2024-06-06, 2024-08-06)', 199.29, NULL ),
( 3, 1, '2024-10-07', '[2024-08-06, 2024-10-06)', 190.94, NULL ),
( 3, 1, '2024-12-08', '[2024-10-06, 2024-12-06)', 246.24, NULL ),
( 3, 1, '2025-02-10', '[2024-12-06, 2025-02-06)', 324.93, NULL ),
( 3, 1, '2025-04-07', '[2025-02-06,2025-04-06)', 228.99, NULL ),
( 3, 1, '2025-06-08', '[2025-04-06,2025-06-06)', 165.05, NULL );
   
   -- TEOM : pas de variation saisonnière. Indépendant du nombre d''occupant ( le plus d'occupants, le moins la charge ). Fractionnable. Donc moyenne basée sur les factures est OK.'
INSERT INTO charges ( fk_type_charge, fk_bien, date_emission, periode, montant, file_name  ) VALUES 
( 8888, 1, '2024-05-01', '[2023-01-01, 2023-12-31]', 1000, NULL ),
( 8888, 1, '2025-05-01', '[2024-01-01, 2024-12-31]', 1000, NULL ),
( 8888, 1, '2026-05-01', '[2025-01-01, 2025-12-31]', 1000, NULL );
    
-- EXCEPTION / SPECIFIC LOCATAIRE. Aucune saisonnalité. Décorrélée du nombre d''occupant. Non Fractionnable. A considérer telle quelle.'
INSERT INTO charges ( fk_type_charge, fk_bien, fk_location, date_emission, montant, file_name, note  ) VALUES
( 9999, 1, 14, '2024-03-05', 200, NULL, 'Parquet : reprises rayures' ),
( 9999, 1, 20, '2025-03-10', 246, NULL, 'LRF : Ménage : couverture poussières / particules sur les murs et plafond. Parquet rayé' );


    
ALTER TABLE charges ENABLE TRIGGER ALL;



-- REGULARISATIONS
-- \copy primmo_bash_dev.regularisation from '/home/yannickletallec/Documents/IMMO-APP/CODE/SQL/CHARGES/Scripts/TEST/Files/LIVE_DATA/regularisation_montlouis.csv' delimiter ';';
-- \copy primmo_bash_dev.ligne_regularisation from '/home/yannickletallec/Documents/IMMO-APP/CODE/SQL/CHARGES/Scripts/TEST/Files/LIVE_DATA/ligne_regularisation_montlouis.csv' delimiter ';';    

\i Data_Equipement.sql

RESET search_path;


\q
 select 
	e.label, actif.label, b.label
from primmo_bash_dev.association_equipement a 
inner join primmo_bash_dev.equipement e on e.id_equipement = a.fk_id_equipement 
inner join primmo_bash_dev.actif actif on a.fk_id_actif = actif.id
inner join primmo_bash_dev.bien b ON actif.fk_bien = b.id;


TABLE primmo_bash_dev.bien;
TABLE primmo_bash_dev.actif;
TABLE primmo_bash_dev.type_charge;
TABLE primmo_bash_dev.charges;
TABLE primmo_bash_dev.locataire;
TABLE primmo_bash_dev.regularisation;
TABLE primmo_bash_dev.ligne_regularisation;
TABLE primmo_bash_dev.ligne_regularisation_type;



TRUNCATE primmo_bash_dev.bien cascade;
TRUNCATE primmo_bash_dev.actif cascade;
TRUNCATE primmo_bash_dev.personas cascade;
TRUNCATE primmo_bash_dev.location cascade;
TRUNCATE primmo_bash_dev.charges RESTART identity CASCADE;
TRUNCATE TEST.REGULARISATION   CASCADE;
TRUNCATE TEST.LIGNE_REGULARISATION RESTART identity cascade;

-----------------------------------------------------------
-----------------------------------------------------------
HIERARCHICAL MODEL

charge 
	id
	fk_type_charge
	ts_date_emission
	montant
	
charge_fractionnable
	periode
	
charge_non_fractionnable
	fk_locataire
