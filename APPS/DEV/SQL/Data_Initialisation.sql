TRUNCATE bien RESTART identity cascade;
TRUNCATE actif RESTART identity cascade;
TRUNCATE personas RESTART identity cascade;
TRUNCATE location RESTART identity cascade;
TRUNCATE charges RESTART identity cascade;
TRUNCATE REGULARISATION RESTART identity CASCADE ;
TRUNCATE LIGNE_REGULARISATION RESTART identity cascade;
-- TRUNCATE ligne_regularisation_type RESTART identity CASCADE ;


\set quittance_tpl `cat ../SCRIPTS/Files/templates/quittance_modele.md`
\set quittance_email_tpl `cat ../SCRIPTS/Files/templates/quittance_email.md`
\set assurance_email_alerte_tpl `cat ../SCRIPTS/Files/templates/assurance_attestation-relance_email_alerte.md`
\set assurance_email_perime_tpl `cat ../SCRIPTS/Files/templates/assurance_attestation-relance_email_perime.md`
\set assurance_email_default_tpl `cat ../SCRIPTS/Files/templates/assurance_attestation-relance_email_default.md`

SET search_path TO document;

INSERT INTO document_gabarit ( label, contenu ) VALUES 
( 'quittance_tpl', :'quittance_tpl' ),
( 'quittance_email_tpl', :'quittance_email_tpl' ),
( 'assurance_email_alerte_tpl', :'assurance_email_alerte_tpl' ),
( 'assurance_email_perime_tpl', :'assurance_email_perime_tpl' ),
( 'assurance_email_default_tpl', :'assurance_email_default_tpl' );


/*
alter database primmo_yannick set primmo.type_compte = 'Propriétaire';
alter database primmo_yannick set primmo.type_stockage = 'Standard';
alter database primmo_yannick set primmo.paiement_defaut_jour_demarrage = '25';
alter database primmo_yannick set primmo.jour_max_paiement_loyer to '12';
alter database primmo_yannick set primmo.pro_rata_arrondi = 'lower';
alter database primmo_yannick set primmo.label = 'Yannick';
alter database primmo_yannick set primmo.type_terme_paiement = 'ECHOIR';
alter database primmo_yannick set search_path = primmo,document;
*/

-- select pg_reload_conf(); -- KO as reload only from files
-- SO : this is required for the parameters to be available in the current session
set search_path = primmo,document,menage,public;

insert into compte_parametres ( label, value ) values 
( 'type_compte', 'Propriétaire' ), 
( 'type_stockage', 'Standard' ), 
( 'paiement_defaut_jour_demarrage', '25' ), 
( 'jour_max_paiement_loyer', '12' ),
( 'pro_rata_arrondi', 'lower'),
( 'label', 'Yannick'),
( 'type_terme_paiement', 'ECHOIR' );

/*
set primmo.type_compte = 'Propriétaire';
set primmo.type_stockage = 'Standard';
set primmo.paiement_defaut_jour_demarrage = '25'; 
set primmo.jour_max_paiement_loyer = '12';
set primmo.pro_rata_arrondi = 'lower';
set primmo.label = 'Yannick';
set primmo.type_terme_paiement = 'ECHOIR';
set se
 INSERT INTO compte_parametres ( label, fk_created_by, bailleur_adresse, denomination_sociale, jour_max_paiement_loyer, jours_consideration_impaye ) VALUES 
( 'Yannick', 50, '30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire', 'Mr Yannick Le Tallec', 12, 25 ); -- all params are STRINGSD ! -( per DB / ROLE / ROLE in DB / FUNCTION / SESSION / LOCAL ( Tx ) w)
*/
-- BIEN
INSERT INTO bien ( label, surface_totale, ts_date_achat, ts_date_mise_en_service, config, note ) VALUES 
( 'Montlouis Maison', 200, '26-10-2020', '01-12-2023', jsonb_build_object( 
		'menage', jsonb_build_object(
			'mdp_menage', 'coup_de_propre',
			'menage_mode', '3' 
		),
		'mode_exploitation_commerciale', 'colocation',
		'charges_recuperables', 
			jsonb_build_object( 
				'regularisation_mode_cloture', 'sur_provision',
				'delais_saisie_factures', '30',
				'charges', jsonb_build_object(
					'1', jsonb_build_object(
						'type', 'fournisseur',
						'depuis', '2020-01-01',
							'config', jsonb_build_object(
									'fournisseur', 'Ville de Montlouis ( DIRECTION DE L''EAU ET DE L''ASSAINISSEMENT
											6, PLACE FRANCOIS MITTERRAND
											37270 MONTLOUIS SUR LOIRE
											02 47 50 93 05
											eau@ville-montlouis-loire.fr )',
										'label', 'point de consommation',
										'reference', '2603',
										'numero_contrat', '13559',
										'periodicite', '4',
										'type_synthetisation', 'forfaitaire',
										'type_facturation', 'mix ( réel / estimatif )',
										'delais_saisie_factures', '90'
								)
					),
					'2', jsonb_build_object(  
						'type', 'fournisseur',
						'depuis', '2020-01-01',
							'config', jsonb_build_object(
									'fournisseur', 'Sowee',
									'PRM', '097 421 128 220 29',
									'periodicite', '1',
									'type_synthetisation', 'n-1',
									'type_facturation','reel',
									'montant_j_ind_back_up', '3',
									'delais_saisie_factures', '30'
								)
					),
					'3', jsonb_build_object(  
						'type', 'fournisseur',
						'depuis', '2020-01-01',
							'config', jsonb_build_object(
									'fournisseur', 'EDF',
									'PDL', ' 09 741 968 104 243',
									'periodicite', '2',
									'type_synthetisation', 'n-1',
									'type_facturation','reel',
									'montant_j_ind_back_up', '0.8',
									'delais_saisie_factures', '30'
								)
						)
				)
		), 
		'TEOM_pourcentage', '60',
		'propriete_adresse', '30 rue du Maréchal Foch, N°7, 37 270 Montlouis sur Loire',
		'quittance_lieux', 'Montlouis sur Loire'
	), 
	'Colocation. 7 chambres potentielles.' ),
( 'Montlouis Atelier', 180, '26-10-2020', '01-07-2021', jsonb_build_object( 
		'menage', jsonb_build_object(
			'menage_mode', '5' 
		),
		'compteur', jsonb_build_object(
			'gestionnaire', 'DIRECTION DE L''EAU ET DE L''ASSAINISSEMENT
					6, PLACE FRANCOIS MITTERRAND
					37270 MONTLOUIS SUR LOIRE
					02 47 50 93 05
					eau@ville-montlouis-loire.fr',
			'type', 'eau',
			'label', 'point de consommation',
			'reference', '2602',
			'numero_contrat', '13562'
		),
		 'TEOM_pourcentage', '40',	
	     'propriete_adresse', '30 rue du Maréchal Foch, 37 270 Montlouis sur Loire' ,
		 'quittance_lieux', 'Montlouis sur Loire'
	),
	'Ensemble de 6 studios découpés dans ancien atelier menuiserie.' ),
( 'Saint Gaultier', 180, '06-10-2022', '06-10-2022',  jsonb_build_object( 
		'menage', jsonb_build_object(
			'menage_mode', '3' 
		),
		'compteur', jsonb_build_object(
			'type', 'eau',
			'gestionnaire', 'SIEPAC de la région de Saint Gaultier
				9 place de l''hôtel de Ville
				36 800 Saint Gaultier
				02 54 24 56 28
				contact@siepac-stgaultier.fr',
			'label', 'référence usager',
			'reference', '00593'
		),
		'propriete_adresse', '38 rue Grande, 36 800 Saint Gaultier',
		'quittance_lieux', 'Saint Gaultier'
	),
	'Ensemble de logements ( 2 garages, 6 apartements, 2 commerces et réserve de croissance en comble de 125m2 environs. Pas de TEOM.' ),
( 'Thouars', 180, '25-05-2021', '25-05-2021', jsonb_build_object ( 
		'menage', jsonb_build_object(
			'menage_mode', '5' 
		),
		'TEOM_pourcentage', '100',
		'propriete_adresse', '25 bis rue de la Porte au Prévost, 79 100 Thouars',
		'quittance_lieux', 'Thouars'
	),
	'Ensemble de 2 apartements ( RDC : studio 29 m2, Et : Duplex : 63 m2 ). Cave en sous sol.' );


-- ACTIF
/*
 * 
 INSERT INTO primmo.actif ( id, label, fk_bien, surface, note ) VALUES 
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
( 'Chambre 7', 1, 19, TRUE, '30 rue du Maréchal Foch, N°7, Chambre 7, 37 270 Montlouis sur Loire', 'Grande chambre sous les combles. Rangement Nombreux. Velux.' );
INSERT INTO actif ( label, fk_bien, surface, est_a_assurer, adresse, PDL, note ) VALUES 
( 'Studio 1', 2, 38, TRUE, '28 bis rue du Maréchal Foch, Studio 1, 37 270 Montlouis sur Loire', '09 74 28 36 41 10 90', 'RAS' ),
( 'Studio 2', 2, 30, TRUE, '28 bis rue du Maréchal Foch, Studio 2, 37 270 Montlouis sur Loire', '09 74 26 91 69 32 03', '06/2025 : Fenetres à changer à la prochaîne relocation. Dont vasistas SDB. SDB sur vide sanitaire ( puisard ? ). S''y trouve une pompe eau grise, jamais servie ( raccordement passe par la SDB : tuyeau PVC 100mm. ). SDB : Pas d''humidité au plafond, mais équipements métallisés oxydés ( du à la nature froide de la matière. ). Inter SDB HS > Applique avec intérupteur.' ),
( 'Studio 3', 2, 20, TRUE, '30 rue du Maréchal Foch, Studio 3, 37 270 Montlouis sur Loire', '09 76 48 33 51 60 56', 'PHOTOS A FAIRE !!! Refait à neuf, fenêtre, coffre, sdb, cuisine, au 01/05/2025. Suite locataire UDAF. Code Coffre : 5667' ),
( 'Studio 4', 2, 20, TRUE, '30 rue du Maréchal Foch, Studio 4, 37 270 Montlouis sur Loire', '09 74 22 57 53 98 32', 'Changer les fenêtres ?. Double vitrage Bois( origine ). 6 ventaux. Meuble Dressing bas de gamme laissé par un locataire. SDB equipéee d''origine sauf cabine de douche : 1er prix 70*70 ( à priori Leroy Merlin ).' ),
( 'Studio 5', 2, 28, TRUE, '30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire', '09 74 25 46 97 54 47', 'Changer les fenêtres ?' ),
( 'Studio 6', 2, 22, TRUE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '09 74 24 02 25 76 12', '' );



INSERT INTO actif ( label, fk_bien, surface, est_louable, est_a_assurer, adresse, note ) VALUES 
( 'Local Technique', 1, 20, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Réserve Personnelle', 1, 15, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Cave Maison', 1, 35, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Cave Maison ( sous rue )', 1, 35, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Cave ( sous Studio 5 )', 2, 35, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Local Commun RDC', 1, 35, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Local Commun 1er', 1, 35, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Entrée Commune ( 28bis )', 2, 6, FALSE, FALSE, '28 bis rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Extérieur ( arrière )', 2, 500, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Extérieur ( côté rue )', 2, 100, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Dépendance Cheminée', 2, 20, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Dépendance Jardin', 2, 20, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', 'Réserve Materiaux & stockage outillage jardin' );

-- début 13
INSERT INTO actif ( label, fk_bien, surface, est_a_assurer, adresse, PDL, note ) VALUES 
( 'Appt 1', 3, 35, TRUE, '38 rue Grande, Apt 1, 36 800 Saint Gaultier', '17608683040970', 'T2 - 1er logement situé sous les combles, côté jardin. Combles ayant servies d''atelier' ),
( 'Appt 2', 3, 43, TRUE, '38 rue Grande, Apt 2, 36 800 Saint Gaultier', '17608393605360', 'T2 - Dans la tour, au premier palier.' ),
( 'Appt B', 3, 29, TRUE, '38 rue Grande, Apt B, 36 800 Saint Gaultier', '17635166398007', 'T1 - Ex projet Air B''n''B. Situé au dessus de l''ancienne bouquinerie. ELEC + combles + commun + boutique' ),
( 'Appt 3', 3, 36, TRUE, '38 rue Grande, Apt 3, 36 800 Saint Gaultier', '17608538323128', 'DUPLEX. Dans la tour, au premier palier.' ),
( 'Appt 4', 3, 36, TRUE, '38 rue Grande, Apt 4, 36 800 Saint Gaultier', '17608827758701', 'Au RDC, dans le bâtiment côté jardin.' ),
( 'Appt 6', 3, 40, TRUE, '38 rue Grande, Apt 6, 36 800 Saint Gaultier', '17608972476568', 'T3 - 1er logement situé sous les combles, côté jardin. Combles ayant servies d''atelier' ),
( 'Commerce 1', 3, 36, TRUE, '38 rue Grande, MMA, 36 800 Saint Gaultier', default, 'MMA ...' ),
( 'Commerce 2', 3, 30, TRUE, '36 rue Grande 36 800 Saint Gaultier', '17635166398007', 'Ex bouquinerie. Située au 36 rue Grande ... ELEC à individualiser ( actuellement prise sur l''appt B. LINKY et ligne à créer.' );

INSERT INTO actif ( label, fk_bien, surface, est_a_assurer, adresse, note ) VALUES 
( 'Garage 1', 3, 20, FALSE, 'rue du centre, Garage 1, 36 800 Saint Gaultier', '' ),
( 'Garage 2', 3, 20, FALSE,'rue du centre, Garage 2, 36 800 Saint Gaultier', '' );


INSERT INTO actif ( label, fk_bien, surface, est_louable, est_a_assurer, adresse, note ) VALUES 
( 'Grande Comble', 3, 100, FALSE, FALSE, '', 'Potentiel.' ),
( 'Petite Comble', 3, 100, FALSE, FALSE, '', 'Potentiel. Actuellement Atelier.' ),
( 'Petit Cellier', 3, 30, FALSE, FALSE, '', 'Potentiel. Sous Appt 6. Réserve locataire Appt 4.' ),
( 'Grand Cellier', 3, 50, FALSE, FALSE, '', 'Potentiel. Sous Appt 1. Réserve locataire Appt 4.' ),
( 'Local Commun Tour', 3, 35, FALSE, FALSE, '', 'Code cadenas 364 ou 483' ),
( 'Entrée Principale ( couloir )', 3, 20, FALSE, FALSE, '', '' ),
( 'Entrée Secondaire ( couloir )', 3, 15, FALSE, FALSE, '', '' ),
( 'Cour', 3, 35, FALSE, FALSE, '', '' ),
( 'Cave', 3, 200, FALSE, FALSE, '', '' ),
( 'WC pied de Tour', 3, 8, FALSE, FALSE, '', 'Sur fosse principale' ),
( 'Dégagement pied de Tour', 3, 2, FALSE, FALSE, '', 'Sur fosse principale' );


INSERT INTO actif ( label, fk_bien, surface, est_a_assurer, adresse, note ) VALUES 
( 'Studio RDC', 4, 29, TRUE, '25 bis rue de la Porte au Prévost, Apt RDC, 79 100 Thouars', 'RDC.' ),
( 'Duplex 1er', 4, 60, TRUE, '25 bis rue de la Porte au Prévost, Apt 1er Et., 79 100 Thouars', 'Duplex...' );
INSERT INTO actif ( label, fk_bien, surface, est_louable, est_a_assurer, adresse, note ) VALUES 
( 'Cave', 4, 30, FALSE, FALSE, '', 'Emplacement Chauffe Eau, apprt RDC. Arrivée d''eau + compteurs divisionnaires. Dépot pour outillage. Espace stockage possible mais accès difficile.');


INSERT INTO actif ( label, fk_bien, surface, est_louable, est_a_assurer, adresse, note ) VALUES 
( 'Cuisine', 1, 20, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'WC RDC', 1, 20, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Salon', 1, 20, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Buanderie', 1, 80, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'SDB Douche', 1, 5, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'SDB Baignoire', 1, 12, FALSE, FALSE, '30 rue du Maréchal Foch, Studio 6, 37 270 Montlouis sur Loire', '' ),
( 'Veranda ( Cuisine Arrière Maison )', 1, 2, FALSE, FALSE, '30 rue du Maréchal Foch, 37 270 Montlouis sur Loire', '' ),
( 'Terasse ( Entre Véranda et Dépendance Cheminée )', 1, 2, FALSE, FALSE, '30 rue du Maréchal Foch, 37 270 Montlouis sur Loire', '' );


-- RESERVATION
INSERT INTO reservation_percues ( id, fk_actif, denomination_reservataire, ts_date_creation, ts_date_peremption, montant_percu, est_confirme, note ) values
(2, 11, 'Mr A. B., 20 ans', '2023-01-10', DEFAULT,  100.00, false, 'Cas de reservation non aboutie. Je ne me rappelle ni du nom ni de l''actif.'),
(3, 7, 'Chichery Brandon, 22 ans', '2025-06-10', DEFAULT,  100.00, true, 'Caution parentale, Décolleteur. Intéressé de travailler à Auchan ? Demander les documents ?'),
(4, 3, 'Andy Nguemo, 20 ans', '2025-08-10', DEFAULT,  100.00, true, 'Apprenti Data Analyst ( SUEZ Montlouis ).'),
(5, 11, 'Guichard Alex', '2025-09-29', DEFAULT,  100.00, true, 'Facteur. Ssouhaite rentrer dans la police. A déjà échoué une fois à l''examen d''entrée.'),
(6, 8, 'Takam Sylvanie', '2025-11-14', DEFAULT,  100.00, true, 'Etudiante en droit. Babysitter en job etudiant. Semble bien saine. Maman entre la france et le cameroun ( Yaoundé ). Caution sur Montlouis ( tante ). Mise en place des frais de gestion ( réduits car location sur recommandation de l''ancien locataire ( Mr Pigné ).'),
(7, 34, 'Guellaff Laurent', '2025-12-17', DEFAULT,  50.00, true, 'Mari de Mme Gaillard ( locataire Garage 2 / St. G ).'),
(8, 47, 'Attoumane Abdallah', '2025-12-15', DEFAULT,  100.00, true, 'Ancien gardien / surveillant pénitenciaire. Reconvertino chauffeur PL ( eventuellement international ) 5 ans ds la même société, exclusivité" en contrepartie du financement du permis.'),
(9, 1, 'Naimi Chaima', '2026-07-05', DEFAULT,  100.00, true, 'Equipière Mc Do La Ville Aus Dames.'),
(10, 27, 'Perroux David', '2026-08-06', DEFAULT,  100.00, true, 'Militaire détaché à Rosnay.');
INSERT INTO reservation_percues ( id, fk_actif, denomination_reservataire, ts_date_creation, ts_date_peremption, montant_percu, type_paiement, est_confirme, note ) values
(11, 7, 'DURAND Tony', '2026-10-17', DEFAULT,  100.00, 'W', default, 'Apprenti tourneur / fraiseur. Maman caution ( nourrice ).');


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
( 'Melle', DEFAULT, 'Arrivée employée LIDL. Dossier fragile. Chèques avance. Forcage cammion devant la porte....', 'Marie', 'Lucas', DEFAULT, DEFAULT, DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Apprenti en taille de pierre. Objectif marbrerie et maconnerie pour autonomie en pose', 'Erwann', 'Savary - Gallais', DEFAULT, DEFAULT, DEFAULT, DEFAULT, 'Problématique état civil. Maman infirmière ( Garante ). Famille nombreuse. Papa menuisier.');


INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, date_depart_reelle, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note ) VALUES 
( 1, 10, DEFAULT, '[2025-05-07,2026-09-01]'::daterange, '2026-07-01', 360, 360, 20, 150, 'Logement neuf à l''entrée.' );

INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note )
VALUES
( 2, 13, DEFAULT, '[2024-01-11,]'::daterange, 370, 370, 15, NULL, '' ), 
( 3, 11, DEFAULT, '[2025-02-26,2025-07-30]'::daterange, 360, 360, 20, NULL, 'Fume à l''intérieur ?' ),
( 4, 11, DEFAULT, '[2024-03-15,2025-02-18]'::daterange, 355, 355, 15, 80, 'Caution en partie conservée.Insuffisances Ménage. Détecteur fumé changé. Nettoyage tapis.' ),
( 5, 8, DEFAULT, '[2023-09-16,2025-11-29]'::daterange, 435, 435, 15, 0, 'Radiateur arraché. Sol lino très dégradé.' ),
( 6,  11, DEFAULT, '[2023-06-03,2024-02-28]'::daterange, 335, 335, 15, 335, '' ),
( 7, 12, DEFAULT, '[2021-12-15,2022-03-22]'::daterange, 415, 415, 15, 415, '' ),
( 8, 8, DEFAULT, '[2022-08-20,2023-08-26]'::daterange, 435, 435, 15, 435,'Reprise divers meuble SDB & entrée.' ),
( 9, 9, DEFAULT, '[2022-05-15,2025-05-31]'::daterange, 385, 385, 15, 100, '' ),
( 10, 13, DEFAULT, '[2021-07-08,2023-12-30]'::daterange, 335, 335, 15, 0, 'Clash serieux au mment de l''EDLS. Mais pas d''adresse pour le retour de caution ( 150 € prévu ). Insuffisances Ménage. Rideau Velux & Store fenêtre à changer.' ),
( 11, 10, DEFAULT, '[2021-07-19,2024-05-31]'::daterange, 310, 310, 15, 0, 'Logement rendu détruit. Refait intégralement ( 9000 € avance trésorerie ! ). UDAF = MAFIA Institutionnelle.' ),
( 12, 9, DEFAULT, '[2021-07-10,2022-05-07]'::daterange, 380, 380, 15, 280, 'Sortie houleuse. Insuffisance ménage classiques + siphon douche bouché par le ménage du locataire. Trace Assurance Habitation ?' ),
( 13, 8, DEFAULT, '[2021-09-03,2022-07-07]'::daterange, 435, 435, 15, 0, 'Situation OK jusqu''à arrivée petit ami. Gitan sorti de prison, pour des faits assez sérieux. Traffic de drogue. Fête. ... Dialogue impossible.' );

INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, date_depart_reelle, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note ) VALUES
( 14, 11, DEFAULT, '[2025-08-18,2025-10-06]'::daterange, '2025-09-20', 340, 340, 20, 320, '' );


INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 1, '2025-05-09', '[2025-05-09,2025-12-28]', DEFAULT, '', 'Crédit Agricole', '' ),
( 2, '2024-08-01', '[2024-01-13,2025-03-31]', DEFAULT, '', 'Macif', '' ),
( 2, '2025-05-22', '[2025-04-01,2026-03-31]', DEFAULT, '', 'Macif', '' ),
( 2, '2026-07-09', '[2026-04-01,]', '2026-04-01', '', 'Macif', 'contrat d''assurance Habitation n° 15538814 - M004' ),
( 3, '2025-05-09', '[2025-05-09,2025-12-28]', DEFAULT, '', 'Crédit Agricole', '' ),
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
( 13, '2021-08-18', '[2021-08-28,2022-08-27]', DEFAULT, '', 'Allianz', '' ),
( 14, '2025-08-15', '[2025-08-21,]', '2025-08-01', '', 'Banque Populaire ( Val de France )', '' );


-- debut à 15
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Melle', DEFAULT, 'Educatrice spé avec la mairie. Ultra égoiste. Obèse. Boulet( te )!', 'Lorada', 'Pichon', DEFAULT, 'lorada1pichon@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Homme de petite taille. Salarié menuiserie. PB alccolémie. ', 'Billy', 'Banc', DEFAULT, 'darksopra@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Grand, Costaud, Golgoth, voix très douce et genre signe astrologique poisson.', 'Florentin', 'Hucault', DEFAULT, 'florentinhucault95@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Africain. Religieux catholique pratiquant. Démon incarné. Ingénieur Informatique ( CapGemini )', 'Gaetan', 'Abessolo', DEFAULT, 'gaetan.abessolo@wabtec.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Salarié Auchan. Gay. Exigent, maniaque.', 'Vincent', 'Marida', DEFAULT, 'vincentmaridat9@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Bon gars. Costaud. Très gentil. Travailleur. Equilibré. Force Tranquille.', 'Denis', 'Rognat', DEFAULT, 'rognatdenis@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Technicien de maintenance electro / info. Alcoolique, à la rue à l''entrée.', 'Remi', 'Nallet', DEFAULT, 'r.nallet8@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Guadeloupéen adopté. Education remarquable. DJ, sportif, beau spécimen. Employé de vigne.', 'Brice', 'Rostal', DEFAULT, 'brice.rosta@yahoo.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Italien, gentil, rêveur, ancien employé CAF. Arrivée de PAris pour calme et emploi en centre d''appel.', 'Bernardo', 'Perrini', DEFAULT, 'parrinibernardo@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Femme Black ( Origine Madagascar ). Toxicomane. Religieuse pratiquante catholique. Arrivée en situation d''urgence : pb ancien job, et ancienne coloc.', 'Lucie', 'Beya', DEFAULT, 'luciebeya.athenza@gmail.com', DEFAULT, DEFAULT, 'Conflit de Valeur. Abus de confiance envers sa caution. Pas d''attestation d''assurance, malgrè moultes relances ... Abandon, mais motif légitime et sérieux pour une fin de bail / congé prématuré ( Autre option, activer l''engagement de la caution ( première à ce jour )). Ne fonctionne qu''hors cadre. Toxicomane et menteuse. Personne dangereuse, pour elle même principalement.   '),
( 'Mr', DEFAULT, 'Africain. Bonne personne. Slasheur. Serveur Restau Geuleton / Etude Logistique. Honnête, aime régler en éspèce.', 'Chris', 'Boulou', DEFAULT, 'wilmailkrisboulou@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Jeune femme du crue. Intègre la coloc suite séparation ( lesbos ) et vente maison. Parcours commercial difficile. Horaire, RDV, retours difficiles à cadrer. Gentille. Aime l''équipe, sa bande de copain. Fille simpl & saine.', 'Noémie', 'Bourdeau-Venault', DEFAULT, 'noemiebourdeau.v@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Jeune homme. Décolleteur. Vient du centre france. Pere employé municipal en piscine. Bon gars. Bon milieu.', 'Brandon', 'Chicheri', DEFAULT, 'brandonchicheri928@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Jeune homme. Maintenance. Parents éleverus de chevaux.', 'Séverin', 'Georget', DEFAULT, 'severingeorget@gmail.com ', DEFAULT, DEFAULT, '' );


INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note ) VALUES 
( 15, 2, DEFAULT, 2, '[2023-12-12,2024-02-24]'::daterange, 340, 680, 30, 0, '+200 € Facturé virtuellement pour parquet rayé. Régul de charges.' ),
( 16, 1, DEFAULT, 2, '[2023-12-11, 2024-03-31]', 450, 900, 30, 0, 'Parti sans prévenir. Clef déposé ds BAL. 1 mois pris sur la caution & le reste déduits pour la régul de charges.' ),
( 17, 4, DEFAULT, 2, '[2024-02-03, 2024-06-06]', 340, 680, 340, 0, 'PB humidité. Conditions météo spécifiques ( vent & pluie orienté sur le pignon de la chambre. Fissue présente et bouchée depuis. Régul de charges.' ),
( 18, 3, DEFAULT, 2, '[2024-02-03, 2024-08-26]', 330, 660, 30, 0, 'Parti sans prévenir. Pertes ( 1 mois de loyer + charges hiver ). Assurance KO.' ),  
( 19, 2, DEFAULT, 2, '[2024-04-06,2025-08-31]'::daterange, 340, 680, 50, NULL, 'Locataire exemplaire. 1 régul de charge déjà effectuée. Minorée. Caution due transférée sur le nouveau bail ( S2 )' ),  
( 20, 6, DEFAULT, 2, '[2024-05-01,2025-07-10]'::daterange, 300, 600, 50, 200, 'Locataire exemplaire.1 régul de charge déjà effectuée. Minorée.' ),  
( 21, 4, DEFAULT, 2, '[2024-10-07,2025-03-13]'::daterange, 340, 680, 50, 0, 'PB relationnel. Invente des pb ( bruit dans les murs ). Déni des remarques des autres. Plusieurs départ à cause de son attitude. Caution réglée en plusieurs fois. Locataire compliqué. Déformation pro. Remarques techniques. Se plaint souvent. Gros nettoyage au départ : murs noirs et odeurs. + charges.' ),
( 22, 5, DEFAULT, 2, '[2024-10-26,2025-02-10]'::daterange, 280, 560, 50, 100, 'Locataire exemplaire. Absent la plupart du temps.' ),  
( 23, 3, DEFAULT, 2, '[2024-11-01,2025-03-08]'::daterange, 340, 680, 50, 150, 'Locataire exemplaire. Déménagé pour une autre coloc à ML, à cause de Mr Nallet.' ),   
( 24, 1, DEFAULT, 2, '[2025-02-01,2025-11-29]'::daterange, 400, 800, 50, 0, 'Locataire menteuese. Pas d''attestation d''assurance. Absente la plupart du temps.' ),  
( 25, 5, DEFAULT, 2, '[2025-02-14,2026-12-12]'::daterange, 280, 560, 50, NULL, 'Locataire exemplaire.' );


-- Noémie ( date fin bial != date depart reelle )
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, date_depart_reelle,  loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note ) VALUES 
( 26, 4, DEFAULT, 2, '[2025-06-01,2025-10-01]'::daterange, '2025-09-05', 340, 680, 50, 570, 'Locataire exemplaire. PB odeur detecté dans la chambre. 1ere solution : achat deodorant... Efficacité à voir dans la durée. Peinture anti-odeur ? Pulvérisation dans le parement pierre ?' );

-- Chicheri -- Caution versée en plusieurs fois
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, date_depart_reelle, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES 
( 27, 7, 3, 2, '[2025-07-18,2026-09-01]'::daterange, '2026-08-31', 340, 680, 2, 50, 0, 'Locataire exemplaire.' ); 

-- Séverin
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note ) VALUES
( 28, 6, DEFAULT, 2, '[2025-08-16,2026-03-07]'::daterange, 340, 340, 50, 200, '' );


INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 15, '2023-12-15', '[2023-12-14,2024-12-14]', DEFAULT, '', 'CIC', '' ), -- pichon
( 16, '2023-12-13', '[2023-12-14,2024-12-14]', DEFAULT, '', 'Lemonade', '' ), -- banc
( 17, '2024-02-19', '[2024-02-03,2025-03-02]', DEFAULT, '', 'Crédit Mutuel', '' ), -- hucaul
( 19, '2024-04-03', '[2024-04-06,]', '2024-04-03', '', 'MAIF', '' ), -- mzridat
( 19, '2025-05-22', '[2025-01-01,]', '2026-01-01', '', 'MAIF', '' ), -- mzridat
( 20, '2024-04-22', '[2024-04-23,2025-04-22]', DEFAULT, '', 'Direct Assurance', '' ), -- rognat
( 20, '2024-11-26', '[2024-11-26,2025-12-31]', DEFAULT, '', 'Banque Populaire', '' ), -- rognat
( 21, '2024-10-07', '[2024-10-23,2025-09-10]', DEFAULT, '', 'GMF', '' ), -- nallet
( 22, '2024-10-07', '[2024-10-28,2025-10-27]', DEFAULT, '', 'GMF', '' ), -- rostal
( 23, '2024-10-24', '[2024-10-28,2025-10-27]', DEFAULT, '', 'Cardiff IARD', '' ), -- parrini ?
( 25, '2025-02-24', '[2025-02-24,2026-02-23]', DEFAULT, '', 'Allianz', '' ), -- boulou
( 26, '2025-05-19', '[2025-05-30,2026-04-30]', DEFAULT, '', 'Thélem', '' ), -- noémie
( 27, '2025-07-25', '[2025-07-18,2025-11-01]', DEFAULT, '', 'MMA', 'Contrat N° : 149 648 153 S' ), -- brandon
( 27, '2025-12-10', '[2025-11-01,2026-11-01]', DEFAULT, '', 'MMA', 'Contrat N° : 149 648 153 S' ),
( 28, '2025-08-14', '[2025-08-16,]', '2025-08-16', '', 'Crédit Mutuel', 'Contrat : BF 7229180' ); -- georget séverin


-- début : 29
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Présent dans les murs. Toxicoman, kassos.', 'Adrien', 'Thomas', DEFAULT, 'annunaki49300@free.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Origine aristo / particule. Apprenti, étudiant ?', 'Etienne', 'Du Fay de Choisinet', DEFAULT, 'edufaydechoisinet@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Fille simplette. Employée Burger King. Parent simple. 2h pour remplir l''acte de cautionnement.', 'Chloé', 'Guérin', DEFAULT, 'c.guerin338@laposte.net', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Etudiante IFSI. Fille Jeune, simple et très sexy.', 'Laurene', 'Devaux', DEFAULT, 'marc.devaux0412@orange.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Père de 3 garçons. Employé en menuiserie ( aimait son ancien employeur ).', 'Johny', 'Dubien', DEFAULT, 'dubienjohnny4@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Etudiante en criminologie ( Forensic ) ou Biologie criminelle.', 'Mathilde', 'Champagne', DEFAULT, 'm.champagne2002@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Intérimaire ( CDI Interim Start People ).', 'Gwenael', 'PENAUD', DEFAULT, 'gwenael.penaud@outlook.fr', DEFAULT, DEFAULT, '');

INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, date_depart_reelle, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, est_bail_repris, note ) VALUES 
( 29, 48, DEFAULT, '[2019-08-01,2022-06-30]'::daterange, DEFAULT, 405, 405, 10, 0, true, 'Impayés. Huissier. Jugement Tribunal Bressuire. Ordonnace d''expulsion. Dette annulée. Pas de dégradation.' );
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation,  date_depart_reelle, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note ) VALUES 
( 30, 47, DEFAULT, '[2021-09-05,2022-07-09]'::daterange, DEFAULT, 275, 290, 15, 200, 'Bon locataire.  Maman caution' ),
( 31, 47, DEFAULT, '[2022-07-19,2024-07-17]'::daterange, DEFAULT, 295, 295, 15, 150, 'Bon locataire.  Papa caution' ),
( 32, 47, DEFAULT, '[2020-08-31,2021-09-04]'::daterange, DEFAULT, 275, 275, 15, 275, 'Bonne locataire.  Maman caution' ),
( 33, 48, DEFAULT, '[2023-05-11,]'::daterange, DEFAULT, 435, 450, 15, NULL, 'Bon locataire. Beau Père Garant.' ),
( 34, 47, DEFAULT, '[2024-09-07,2025-08-31]'::daterange, '2025-08-15', 335, 335, 15, 215, 'Bonne locataire. Père Garant.' ),
( 35, 47, DEFAULT, '[2025-08-25,2026-01-21]'::daterange, '2026-01-10', 335, 335, 15, 0, 'Impayé : Décembre 2025 + Prorata Janvier. Sortie Wannagène - Vidage appartement et ménage fait par mes soins.' );

INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 29, '2021-09-06', '[2021-09-06,2022-09-04]', DEFAULT, '', 'Mutuelle de Poitiers Assurance', '' ),
( 30, '2022-07-18', '[2022-07-21,2023-07-01]', DEFAULT, '', 'AXA', '' ),
( 31, '2022-07-18', '[2022-07-21,2023-07-01]', DEFAULT, '', 'Macif', '' ),
( 32, '2023-05-10', '[2023-05-10,2024-02-01]', DEFAULT, '', 'GMF', '' ),
( 33, '2025-02-27', '[2025-02-27,2026-03-05]', DEFAULT, '', 'Crédit Agricole', '' ),
( 34, '2024-09-07', '[2024-09-07,]', '2024-09-07', '', 'MACIF', '' ),
( 35, '2025-08-28', '[2025-08-28,2026-08-01]', DEFAULT, '', '?', '' );


-- debut 36
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Apprenti Metallurgie à St G. Originaire de Descartes ?', 'Vivien', 'Gaillard', DEFAULT, 'vivien.gaillard07@gmail.com', DEFAULT, DEFAULT, ''),
( 'Melle', DEFAULT, 'Salariée EHPAD Argenton. Souhaite intégrer celui de St Gaultier.', 'Selma', 'Pirot', DEFAULT, 'selmapirot53@gmail.com', DEFAULT, DEFAULT, ''),
( 'Mme', DEFAULT, 'Voisine Rue du centre. En départ vers Tunisie ( maghreb ). Mignonne.', 'Laurence', 'Leva', DEFAULT, '', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Maire de St. G. Voisin rue du centre. Vendeur important de pièces détachées moto.', 'Bruno', 'Chartier', DEFAULT, DEFAULT, DEFAULT, DEFAULT, ''),
( 'Sté', DEFAULT, 'Entrepreneur. Dirige la sté Event37. Ex patron de la guinguette de Montbazon. Constructeur de maison.', '', 'CORTE', DEFAULT, 'contact@events37.fr', DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Black. Gorille. Entrepreneur bâtiment. Chef Equipe Alpha. Décédé dau pays dans un investissement sur optimisé, sous qualitatif qui s''est effondré.', 'Abdelaziz', 'Zimmaro', DEFAULT, DEFAULT, DEFAULT, DEFAULT, ''),
( 'Mr', DEFAULT, 'Kassos. Toxicomane. Ancien maître chien. Dans les murs. Ecorchés de la vie. Gentil bougre.', 'Gérard', 'Lecroq', DEFAULT, DEFAULT, DEFAULT, DEFAULT, ''),
( 'Mme', DEFAULT, 'Salariée EHPAD ST. Gaultier. Gauchiste de base.', 'Erika', 'Santax Seve de Jardin', DEFAULT, 'boem@live.fr', DEFAULT, DEFAULT, ''),
( 'Sté', DEFAULT, 'Antenne du groupe MMA détenu par Mme Murielle Maréchal. Tenu par sa fille Charlotte.', 'Guy Meunier', 'MMA', DEFAULT, 'murielle.marechal@mma.fr', DEFAULT, DEFAULT, '');


INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, date_depart_reelle, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note ) VALUES 
( 36, 27, DEFAULT, '[2024-07-27,2026-10-15]'::daterange, '2026-08-31', 360, 360, 30, 200, 'Elec Fournie : +50€ ( total : 440 € ). Compteur LINKY à son nom depuis 11/2025. EDLS par J. SABAU.' );
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note ) VALUES 
( 37, 28, DEFAULT, '[2025-02-27,2025-09-05]'::daterange, 320, 320, 15, 200, 'Elec Fournie : +65€ ( total : 400 € )' ),
( 38, 34, DEFAULT, '[2024-12-01,2025-12-14]'::daterange, 41.25, 50, 0, 0, 'Paiement annuel.' ),
( 39, 35, DEFAULT, '[2024-11-21,2025-12-16]'::daterange, 41.60, 50, 0, 0, 'Päiement annuel.' ),
( 40, 35, DEFAULT, '[2023-12-01,2024-11-01]'::daterange, 45.80, 50, 0, 0, 'Garage pour stockage matériels de construction. Projet maison bois au lac d''Eguzon.' ),
( 41, 34, DEFAULT, '[2023-11-02,2024-11-20]'::daterange, 45.80, 50, 0, 0, 'Garage pour stockage matériel recup de chantier. Niveau déchets. Rien à récupérer.' );
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, periode_occupation, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, est_bail_repris, note ) VALUES 
( 42, 30, DEFAULT, '[2014-10-08,]'::daterange, 250, 250, 10, NULL, true, 'Appartement ravagé. Abus de bail, par l''occupation du jardin, commun, empêchant la location d''un appartement partageant le passage. Jusqu''à 5 chiens ds l''appartement. Fin 08/2026, suite pb santé important, incapacité à marcher, perte des sensations ds les mains ... Mr Lecroq est évacué par les pompiers en urgence, à l''hôpital de Le Blanc. 2 de ses amis ( Dider et Denis s''occupent de nourrir les chiens. En l''absence de maître, ils doivent s''occuper de les donner.( Ali, ex chien du locataire ira avec le meilleur ami du locataire, la mére ( staffie ) repart avec son maître ( Denis ) ainsi que Thanos. Bobbix, trouvera preneur. Le pb se pose avec Melle Brown ( actuellement enceinte de Bobbix ), pas de preneur trouvé et les spa contactées n''ont plus de place. Les dégradations de l''appartement sont conséquentes, dues à la présence des chiens et à un lanque total d''entretient par l''occupant. Chiffrage estimé pour remise en état : 25 000 €. Accord oral et un premier paiement de 200 € ( en espèce ) obtenu la veille du départ du locataire pour la mise en place d''un provisionnement mensuel. Fin aout, départ hospitalisation en urgence à l''hôpital de Le Blanc. Placé en SSR et avenir incertain ( trop jeune pour EHPAD et plac en centre spécialisée limitées + liste attente longue ). A priori retour au domicile impossible ( à confirmer ). Au 12 / 10 / 2026 demande de curatelle en cours. ( SSR Tomassin, bâti à droite de l''hôpital' ),
( 43, 26, DEFAULT, '[2016-06-01,2026-07-09]'::daterange, 259, 259, 20, 0, true, 'SDB refaite à neuf 11/2023. VMC ajoutée 02/2024 - cuisine & sdb. 10 ans ancienneté. Gros ménage non fait, murs profondemment incrusté de saleté. Coursive non entretenue.Impacts et trous ds les murs. Tâches et dégradation nombreuses. Pour toutes ces raisons, caution conservée.' ),
( 44, 32, DEFAULT, '[1991-12-17,]'::daterange, 250, 250, 17.14, NULL, true, 'Bail Commercial. Rénov des WC RDC Tourelle pour eux.' );


INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, adresse_assuree, emetteur, note ) VALUES 
( 36, '2025-05-22', '[2024-10-01,2025-09-30]', '', 'AXA', '' ),
( 36, '2025-12-04', '[2025-10-01,2026-09-30]', '', 'AXA', '' ),
( 37, '2025-02-28', '[2025-02-28,2026-02-01]', '', 'AXA', '' ),
( 42, '2021-07-06', '[2021-07-06,2022-07-01]', '', 'Filiassur', '' ),
( 42, '2025-01-03', '[2025-02-01,2026-01-31]', '', 'La Banque Postale Assurance', '' ),
( 42, '2025-01-03', '[2026-02-01,2027-01-31]', '', 'La Banque Postale Assurance', 'N° Contrat : NM24123086' ),
( 43, '2023-11-20', '[2023-06-01,2024-06-01]', '', 'MMA', '' ),
( 43, '2025-06-05', '[2025-06-01,2026-06-01]', '', 'MMA', '' ),
( 44, '2025-06-23', '[2025-01-01,2026-12-31]', '', 'MMA', 'MMA Pro-PME' );



-- Maridat / Transfert ML / CH2 > ML / S2 
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note ) VALUES 
( 19, 9, DEFAULT, DEFAULT, '[2025-09-01,]'::daterange, 435, 435, 15, NULL, '' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 45, '2025-08-26', '[2025-08-31,]', '2026-01-01', '', 'MAIF', '' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 45, '2026-10-13', '[2026-01-01,]', '2026-12-31', '', 'MAIF', '' );

-- Sandrine Tremblay
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mme', DEFAULT, 'Aide Médico Sociale.', 'Sandrine', 'Tremblay', DEFAULT, 'vouvrillon.com@hotmail.fr', DEFAULT, DEFAULT, 'Handicap. Prothèse Mollet. Arrive de la Guadeloupe.');
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, loyer_charges, montant_caution_restituee, note ) VALUES 
( 45, 4, DEFAULT, 2, '[2025-09-08,2026-02-05]'::daterange, 340, 680, 50, 300, '' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 46, '2025-09-05', '[2025-09-08,]', '2026-09-01', '', 'AXA', '' );


-- Andy NGUEMO
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Apprenti Data Analyst.', 'Andy', 'Nguemo', DEFAULT, 'nguemoa2@gmail.com', DEFAULT, DEFAULT, 'Africain. Titre de Séjour. Formation Master Data Analyst / Ingénieur.');
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, date_depart_reelle, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES 
( 46, 3, 4, 2, '[2025-09-14,2026-08-16]'::daterange, '2026-08-09', 340, 680, 2, 50, 100, 'Régul + Retenue de 75 € pour non ménage...' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, emetteur, note ) VALUES 
( 47, '2025-11-22', '[2025-11-22,2026-08-31]', 'ADH ( Assurance Etudiante )', '' );



-- ML / S4 / Alex Guichard
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Facteur / Aspirant Policier.', 'Alex', 'Guichard', DEFAULT, 'galex.37110@icloud.com', DEFAULT, DEFAULT, 'Sang Mélé Réunionnais. Beau garçon. Sensible. QI faible. 2 échecs à l''examen de police.');
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mme', 'caution', 'Retraitée ?', 'Marie Laurence', 'Garet', DEFAULT, NULL, DEFAULT, DEFAULT, 'Relation : Grand Parent. Logée en HLM chez Val Touraine Habnitat.');
INSERT INTO location ( fk_personas, fk_caution, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES 
( 47, 48, 11, 5, DEFAULT, '[2025-10-07,2026-06-16]'::daterange, 360, 360, 1, 15, 300, 'Changement du chauffe eau qqes jours après entrée. Fourniture joint pour isoler porte entrée à la demande du locataire. Cigarettes ? ' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 48, '2025-10-16', '[2025-10-15,2026-10-09]', NULL, '', 'Direct Assurance', '' );

-- St G / AB / Chloe Bailey ( décalage ds personas du à la caution )
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Melle', DEFAULT, 'Assistante RH.', 'Chloé', 'Bailey', DEFAULT, 'chloe04bailey@gmail.com', DEFAULT, DEFAULT, 'Jeune fille qui prend un nouveau départ en quitttant sa région natale en charente, migre en Brenne pour se rapprocher de sa meilleure amie.');
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES 
( 49, 28, DEFAULT, DEFAULT, '[2025-09-14,]'::daterange, 300, 300, 1, 15, NULL, '' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 49, '2025-11-07', '[2025-11-08,2026-03-05]', NULL, '', 'Allianz', '' ),
( 49, '2026-07-09', '[2026-03-06,2027-03-05]', NULL, '', 'Allianz', 'contrat Allianz Habitation n° AF302427983 souscrit auprès d''Allianz IARD.' );



-- Insertion propriétaire /  50
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', 'proprietaire', 'Gestion de Patrimoine & Bailleur privé.', 'Yannick', 'Le Tallec', DEFAULT, 'yannick9letallec@@gmail.com', DEFAULT, '30 rue du Maréchal Foch, Studio 5, 37 270 Montlouis sur Loire', 'Informaticien d''origine. Développement FE / BE / DB. 3 sites en détention pour 23 actifs.' );
-- Insertion gestionnaire ( Sté ) / 51
INSERT INTO personas( denomination, role, activite, intitule, email, telephone, adresse, note ) VALUES 
( 'Sté', 'gestionnaire', 'Gestion de Patrimoine.', 'Hamelin Patrimoine ', 'c.hamelin@hamelin-patrimoine.fr', '06 85 71 12 40', '9 rue Vieille, 37 270 VERETZ', '' );
INSERT INTO personas( denomination, role, activite, prenom, nom, fk_est_membre_de, email, telephone, adresse, note ) VALUES 
( 'Mr', 'gestionnaire', 'Directeur', 'Clément', 'Hamelin', 51, 'c.hamelin@hamelin-patrimoine.fr', '06 85 71 12 40', DEFAULT, '' );
INSERT INTO personas( denomination, role, activite, prenom, nom, fk_est_membre_de, email, telephone, adresse, note ) VALUES 
( 'Mr', 'gestionnaire', 'Apprenti', 'Yazid', 'Delcros', 51, 'ydelcros@hamelin-patrimoine.fr', '06 69 60 86 68', DEFAULT, '' );


-- ML / S4 / Sylvannie Takam
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Melle', DEFAULT, 'Etudiante droit.', 'Sylvannie', 'Takam', DEFAULT, 'sylvannie10@gmail.com', DEFAULT, DEFAULT, 'Jeune camerounaise. Etudiante en droit. Se rapproche de sa tante ( Garante par ailleurs ). Cumule plusieurs petits jobs ( nounou ... )');
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mme', 'caution', 'Employée assurance ( Matmut )', 'Antoinette Prudencienne', 'Fopa Sop', DEFAULT, NULL, DEFAULT, DEFAULT, 'Relation : Tante.');
INSERT INTO location ( fk_personas, fk_caution, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES 
( 54, 55, 8, 6, DEFAULT, '[2025-12-12,]'::daterange, 435, 435, 2, 15, NULL, 'Lino remis en état ( 10aine de patch ). Sèche serviette repeint. Tous joints silicones refaits à neuf. Radiateur à fixer.' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 50, '2025-12-13', '[2025-12-13,2026-12-31]', NULL, '', 'Matmut', 'No Souscripteur : 980 0043 99470 V 8F. contrat Habitation Matmut Etudiants no 8F' );


-- Garages St. Gaultier
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mme', DEFAULT, 'Retraitée', 'Chantal', 'Gaillard', '1947-01-21', DEFAULT, NULL, DEFAULT, 'Compagne de Mr Guelaff');
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES
( 56, 35, default, DEFAULT, '[2025-12-17,]'::daterange, 41.60, 50, 1, 0, null, 'Päiement annuel. ( 500 € ).' );
-- disable trigger all / bugs in neon cloud... triggers seems to be auto added to users table / security / performance issues ... ?

INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Retraité', 'Laurent', 'Guellaff', '1962-08-10', DEFAULT, '06 62 19 14 99', '18 rue des Dames, 36800 Migné', 'Compagnon de Mme Gaillard.');
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES
( 57, 34, 7, default, '[2026-01-06,]'::daterange, 41.60, 50, 1, 0, null, 'Paiement annuel. ( 500 € ).' );


-- Thouars / Attoumane
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Ancien surveillant Pénitenciaire, en reconversion chauffeur PL', 'Abdallah', 'Attoumane', '1962-08-10', DEFAULT, '07 68 67 29 98', DEFAULT, 'Originaire de Mayotte. Aime le foot. Boire des bières avec ses pots. Réseau de Réunionnais.');
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, date_rcp_dde_conge, note ) VALUES
( 58, 47, 8, default, '[2026-01-10,2027-01-23]'::daterange, 335, 335, default, 15, NULL, '2026-10-23', 'RCP Congé : pb postal ( erreur distribution / delai rappatrier le document )' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 53, '2026-01-15', '[2026-01-15,2027-01-01]', NULL, '', 'AXA', '' );


-- ML / Coliving / Soares
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Employé chez Mac Donald pour payer son permis de conduire. Souhaites reprendre un BTS ds le BTP,avec une entreprise cible : Garcia.', 'Malo', 'Soares', '2007-09-20', 'soaresmalo86@gmail.com', '06 58 80 84 20', DEFAULT, 'Originaire de Mayotte. Aime le foot. Boire des bières avec ses pots. Réseau de Réunionnais.');
INSERT INTO location ( fk_personas, fk_actif, fk_type_bail, periode_occupation, date_rcp_dde_conge, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES
( 59, 2, 2, '[2026-04-18,2026-12-02]'::daterange, '2026-11-02', 340, 680, default, 50, NULL, 'Caution réglée avec 1 chèque de 340 € et 3 chèques de 130 €. Beau père employé ds une boite de BTP ( dont dératisation ). Début octobre 2026 point de vigilance ménage pour éviter retenue sur caution ( buanderie rarement effectuée ). Peu de retour / absence de réactivité.' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 54, '2026-04-23', '[2026-04-24,2027-04-23]', NULL, '', 'Direct Assurance', 'contrat habitation n° 200035272016' );

-- ML / Coliving / Jules Banga ...
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Employé chez Otis. En retrait ( pré séparation ? ), d''avec sa copine suite à la naissance de son bébé. Intéressé par un investissement locatif, mais investissement qui se passe mal en cours au pays ( Cameroun ). TRansfert d''argent pour les travaux mais fuites ...', 'Jules', 'BANGA KIBAMBAHERMANN', '2007-09-20', 'julessbanga@gmail.com', '07 77 18 30 55', DEFAULT, 'Originaire de Mayotte. Aime le foot. Boire des bières avec ses pots. Réseau de Réunionnais.');
INSERT INTO location ( fk_personas, fk_actif, fk_type_bail, periode_occupation, date_depart_reelle, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES
( 60, 4, 2, '[2026-04-21,2026-07-08]'::daterange, '2026-07-02', 340, 680, default, 50, 600, 'A sortir de la compta. Aucune assurance souscrite.' );


-- PRESTATAIRES
INSERT INTO personas ( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', 'prestataire', 'Homme Toutes Mains', 'Jonathan', 'SABAU', DEFAULT, 'j.sabau@gmail.com', DEFAULT, DEFAULT, 'Homme toute main. Ménage, manutention, équipé d''une remorque. Potentiel pour gestion / suivi locatif.' ),
( 'Mr', 'prestataire', 'Artisan Tous Corps Etat', 'Rémi', 'VANNIER ( VANNELEC )', DEFAULT, 'vannelec@gmail.com', DEFAULT, DEFAULT, 'Artisan qualifié, compétent et intelligent. Electricité, plmoberie, placo ... Bailleur, multi propriétaire ( RP, étang, immeuble ( 2/3 actifs ). Réparateu ( flipper, baby foot, electro ménager ... )' ),
( 'Mr', 'prestataire', 'Nettoyage', 'Lucas', 'ROUFFIGNAC ( LRF Nettoyage )', DEFAULT, 'lrfnettoyages@gmail.com', DEFAULT, DEFAULT, 'Jeune homme indépendant spécialisé dans le nettoyage.' );

INSERT INTO prestation_contrat ( fk_personas, fk_bien, date_demarrage, note ) VALUES 
( 61, 3, '2024-06-01', 'Gère le ménage des communs.' ),
( 63, 1, '2024-06-19', 'Gère le ménage des communs. ds la colocation.' );


-- St. G / Renard Alexy + caution
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Apprentissage BTS commerce Passionné de voitures.', 'Alexis', 'Renard', NULL, 'alexisre36@gmail.com', '07 72 28 61 50', DEFAULT, '');
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', 'caution', 'Militaire. Ancien gardien de prison.', 'Arnaud', 'Renard', NULL, 'alexisre36@gmail.com', NULL, '13 rue Michel Guillemont, Et. 0, 36 000 Chateauroux', '');
INSERT INTO location ( fk_personas, fk_actif, fk_caution, fk_type_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES
( 64, 29, 65, 1, '[2026-07-15,]'::daterange, 375, 375, default, 15, NULL, '' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 56, '2026-07-18', '[2026-07-17,]',  '2026-07-01', NULL, 'BPCE', 'contrat habitation n° 019037940' );

-- ML / EUDES + caution
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Ancien maçcon. Alcoolique. En reconstruction, sevrage depuis 2 ans. Travail actuellement auprès d''enfants. Parents entrepreneurs ( location machines outils, parc loisir ( cowby / indien ).', 'Christopher', 'Eudes', NULL, 'eudeschristopher39@gmail.com', '07 62 03 72 92', DEFAULT, '06 59 48 38 72 ( petite amie. Travaille à Paris. Employée de Mairie.');
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', 'caution', 'Retraité', 'Patrick', 'Eudes', NULL, 'eudes.patrick@orange.fr', NULL, '2 L''hôtel Valet, 50800 La Lande d''Airou.', 'Ancien entrepreneur ( location machines-outils / engins chantier ).' );
INSERT INTO location ( fk_personas, fk_actif, fk_type_bail, fk_caution, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES
( 66, 11, 1, 67, '[2026-07-11,]'::daterange, 360, 360, default, 20, NULL, '' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 57, '2026-07-17', '[2026-07-15,2027-07-15]',  NULL, NULL, 'CIC', 'contrat habitation n° BF7317527.' );

-- ML / Maison / CH1 / Colocation Chaima
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, fk_est_recommande_par, note ) VALUES 
( 'Melle', DEFAULT, 'Equipière Mac Donald''s.', 'Chaïma', 'Naïmi', '2004-12-19', 'naimichaima4@gmail.com', '06 01 11 03 18', DEFAULT, 59, 'Passionnée de moto / VTT. Streameuse Cosplay. En conflit avec sa mère. ');
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, caution_paiement_plan, loyer_charges, montant_caution_restituee, note ) VALUES
( 68, 1, 9, 2, '[2026-08-03,]'::daterange, 400, 800, 3, array[ 400, 200, 200 ], 50, NULL, '' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 58, '2026-08-05', '[2026-08-05,2027-08-05]',  NULL, NULL, 'Crédit Agricole', 'contrat habitation n° 11342852906.' );

-- ML / S3 / Y. Voisin
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Employé Marie Blachère/ Grand Frais.', 'Yliess', 'Voisin', NULL, 'yliessvoisin@gmail.com', '07 69 79 25 30', DEFAULT, ''),
( 'Mr', 'caution', 'Electricien.', '', 'Voisin', NULL, '', '', DEFAULT, '');
INSERT INTO location ( fk_personas, fk_actif, fk_type_bail, fk_caution, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES
( 69, 10, 1, 70, '[2026-08-09,]'::daterange, 360, 360, default, 20, NULL, 'Attente importante pour obtenir l''atestation d''assurance.' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 59, '2026-09-12', '[2026-08-22,2027-08-21]',  NULL, NULL, 'Groupama', 'N° client : 61169848. N° souscripteur : 42740231. N° contrat : 427402310001.' );


-- St Gaultier // D. Perroux
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Militaire sur la base de Rosnay.', 'David', 'Perroux', NULL, 'david.perroux99@gmail.com', '07 71 80 98 78', DEFAULT, '');
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES
( 71, 27, 10, 1, '[2026-08-31,]'::daterange, 370, 370, default, 20, NULL, 'EDLE : J. Sabau.' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 60, '2026-09-12', '[2026-09-01,2027-09-01]',  NULL, NULL, 'Crédit Mutuel', 'contrat habitation n° BF8371455.' );

-- SCI KOLENMEN ( KEEP IN PLACE )
INSERT INTO personas( denomination, role, activite, intitule, date_naissance, email, telephone, adresse, note ) VALUES 
( 'SCI','proprietaire', 'Détention et exploitation de bâtiment immobilier.', 'KOLENMEN', DEFAULT, 'kolenmen.yannick@gmail.com', '06 51 34 53 31', '30 rue du Maréchal Foch, 37 270 Montlouis sur Loire', '');

-- SAINT GAULTIER / NOAH OLIVER
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, note ) VALUES 
( 'Mr', DEFAULT, 'Apprenti Ferronier chez Sté Reignoux ( Rivarennes ).', 'Noah', 'Ovier', NULL, 'noah.ovier@gmail.com', '07 67 66 56 42', DEFAULT, 'Recommandé par Mr Guillon ( directeur du site ).'),
( 'Mme', 'caution', 'Fonctionnaire ARS / Ingé Chef Service Sanitaire', 'Françoise', 'Moraguez', NULL, null, null, DEFAULT, '');
INSERT INTO location ( fk_personas, fk_actif, fk_type_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES
( 73, 26, 1, '[2026-09-27,]'::daterange, 365, 350, default, 15, NULL, 'Tx réalisés en urgence pour permettre une entrée ASAP cause démarrage apprentissage qqes jours après. ( peinture totale mur et plafond. NEUF : plaque vitro 2 feux, mitigeur, hotte. Réfection des joints de cuisine. Reste les plaintes et chambranles en état d''usage.  EDLE : J. Sabau. Porte coursive endommagée le 01/10/2026 ( serrure arrachée de la porte et penne cassé ).' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 61, '2026-10-02', '[2026-09-28,2026-12-31]',  NULL, '2026-09-28', 'Matmut', 'No Souscripteur : 980 0035 93529 S 8F. Contrat Habitation Matmut Etudiants no 8F. Agence Blois : 02 54 58 85 40.' );


-- TONY DURANT
INSERT INTO personas( denomination, role, activite, prenom, nom, date_naissance, email, telephone, adresse, fk_est_recommande_par, note ) VALUES 
( 'Mr', DEFAULT, 'Apprenti Tourneur / Fraiseur.', 'Tony', 'Durand', NULL, NULL, '07 86 18 38 21', default, 68, ''),
( 'Mme', 'caution', 'Nourrice.', 'Jessica', 'Blaise', NULL, 'jessicalya91@hotmail.fr', '', DEFAULT, null, '');
INSERT INTO location ( fk_personas, fk_actif, fk_reservation, fk_type_bail, date_signature_bail, periode_occupation, loyer_hc, montant_caution, caution_nb_versement_initial, loyer_charges, montant_caution_restituee, note ) VALUES
( 75, 7, 11, 2, '2026-10-31', '[2026-11-01,)'::daterange, 340, 680, 2, 50, NULL, 'Recommandé par Chaîma.' );
INSERT INTO assurance_resp_civ ( fk_location, ts_date_emission, periode_assuree, jour_reconduction, adresse_assuree, emetteur, note ) VALUES 
( 62, '2026-11-11', '[2026-11-01,]', '2027-01-01', NULL, 'Matmut', '' );

ALTER TABLE charges DISABLE TRIGGER ALL;


-- CHARGES :: REAL DATA
    -- EAU : pas / peu de variation saisonnière. Linéaire au nombre d''occupant. Fractionnable. Donc moyenne basée sur les factures est OK
INSERT INTO charges ( fk_type_charge, fk_bien, fk_location, date_emission, periode, montant, note, file_name ) VALUES 
( 1, 1, null, '2023-11-21', '[2022-10-04, 2023-08-22)', 98.30, 'réelle', NULL ),
--( 1, 1, null, '2024-05-10', '[2023-08-22, 2024-03-31)', 100.72, 'estimative', NULL ),
--( 1, 1, null, '2024-11-18', '[2023-08-22, 2024-09-16]', 427.08, 'réelle', NULL ),
( 1, 1, null, '2024-05-10', '[2023-08-22, 2024-09-16)', 527.80, 'réelle', NULL),
--( 1, 1, null, '2025-05-09', '[2024-09-16, 2025-03-31]', 155.05, 'estimative', NULL ),
--( 1, 1, null, '2025-11-13', '[2025-03-31, 2025-08-08)', 431.17, 'relle', NULL),
( 1, 1, null, '2025-11-13', '[2024-09-16, 2025-08-08)', 586.22, 'réelle', NULL),
( 1, 1, null, '2026-05-04', '[2025-08-08, 2026-05-01)', 266.53, 'réelle', NULL);
   
    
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
( 2, 1, '2025-06-15', '[2025-05-04, 2025-06-04)', 100.79, 'Energie - a4JSm000002U2o7.pdf', '' ),
( 2, 1, '2025-07-15', '[2025-06-04, 2025-07-04)', 59.65, 'Energie - a4JSm000002e9Zk.pdf', '' ),
( 2, 1, '2025-08-15', '[2025-07-04, 2025-08-04)', 66.46, 'Energie - a4JSm000002oBOz.pdf', '' ),
( 2, 1, '2025-09-15', '[2025-08-04, 2025-09-04)', 65.45, 'Energie - a4JSm000002xqMU.pdf', '' ),
( 2, 1, '2025-10-15', '[2025-09-04, 2025-10-04)', 107.85, 'Energie - a4JSm0000037R6h.pdf', '' ),
( 2, 1, '2025-11-15', '[2025-10-04, 2025-11-04)', 229.24, 'Energie - a4JSm000003KtrS.pdf', '' ),
( 2, 1, '2025-12-15', '[2025-11-04, 2025-12-04)', 398.61, 'Energie - a4JSm000003Usam.pdf', '' ),
( 2, 1, '2026-01-15', '[2025-12-04,2026-01-04)', 170.29, 'Energie - a4JSm000003YCwH.pdf', '' ),
( 2, 1, '2026-02-06', '[2026-01-04,2026-02-04)', 709.99, '', '' ),
( 2, 1, '2026-03-06', '[2026-02-04,2026-03-04)', 332.13, '', '' ),
( 2, 1, '2026-04-06', '[2026-03-04,2026-04-04)', 298.77, '', '' ),
( 2, 1, '2026-05-06', '[2026-04-04,2026-05-04)', 162.82, '', '' ),
( 2, 1, '2026-06-06', '[2026-05-04,2026-06-04)', 170.24, '', '' ),
( 2, 1, '2026-07-06', '[2026-06-04,2026-07-04)', 63.78, '', '' ),
( 2, 1, '2026-08-06', '[2026-07-04,2026-08-04)', 47.01, '', '' ),
( 2, 1, '2026-09-06', '[2026-08-04,2026-09-04)', 48.46, '', '' ),
( 2, 1, '2026-10-06', '[2026-09-04,2026-10-04)', 65.08, '', '' ),
( 2, 1, '2026-11-06', '[2026-10-04,2026-11-04)', 282.42, '', '' );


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
( 3, 1, '2025-06-08', '[2025-04-06,2025-06-06)', 165.05, NULL ),
( 3, 1, '2025-08-18', '[2025-06-06,2025-08-06)', 172.49, NULL ),
( 3, 1, '2025-10-07', '[2025-08-06,2025-10-06)', 126.49, NULL ),
( 3, 1, '2025-12-07', '[2025-10-06,2025-12-06)', 143.16, NULL ),
( 3, 1, '2026-02-08', '[2025-12-06,2026-02-06)', 166.62, NULL ),
( 3, 1, '2026-04-08', '[2026-02-06,2026-04-06)', 154.55, NULL ),
( 3, 1, '2026-06-08', '[2026-04-06,2026-06-06)', 191.93, NULL ),
( 3, 1, '2026-08-08', '[2026-06-06,2026-08-06)', 171.81, NULL ),
( 3, 1, '2026-10-07', '[2026-08-06,2026-10-06)', 133.64, NULL );
   


   -- TEOM : pas de variation saisonnière. Indépendant du nombre d''occupant ( le plus d'occupants, le moins la charge ). Fractionnable. Donc moyenne basée sur les factures est OK.'
INSERT INTO charges ( fk_type_charge, fk_bien, date_emission, periode, montant, file_name  ) VALUES 
( 8888, 1, '2024-05-01', '[2023-01-01, 2023-12-31]', 1000, NULL ),
( 8888, 1, '2025-05-01', '[2024-01-01, 2024-12-31]', 1000, NULL ),
( 8888, 1, '2026-05-01', '[2025-01-01, 2025-12-31]', 1000, NULL ),
( 8888, 1, '2027-05-01', '[2026-01-01, 2026-12-31]', 1000, NULL ),
( 8888, 4, '2024-05-01', '[2023-01-01, 2023-12-31]', 210, NULL ),
( 8888, 4, '2025-05-01', '[2024-01-01, 2024-12-31]', 210, NULL ),
( 8888, 4, '2026-05-01', '[2025-01-01, 2025-12-31]', 210, NULL );
    
-- EXCEPTION / SPECIFIC LOCATAIRE. Aucune saisonnalité. Décorrélée du nombre d''occupant. Non Fractionnable. A considérer telle quelle.'
INSERT INTO charges ( fk_type_charge, fk_bien, fk_location, date_emission, montant, file_name, note  ) VALUES
-- LORADA
( 9999, 1, 14, '2024-03-05', 200, NULL, 'Parquet CH2 : reprises rayures' ),
-- NALLET
( 9999, 1, 21, '2025-03-10', 246, NULL, 'LRF : Ménage : couverture poussières / particules sur les murs et plafond. Parquet rayé' ),
-- NOEMIE
( 9999, 1, 26, '2025-08-31', 200, NULL, 'Parquet ML CH4 : reprises rayures' ),
-- ANDY
( 9999, 1, 47, '2026-09-30', 75.92, NULL, 'Aucun ménage effectué sur la période.' ),
-- CHICHERI
( 9999, 1, 27, '2026-09-25', 200, NULL, 'Tâche de sang sur matelas. Matelas retourné...' ),
( 9999, 1, 27, '2026-09-25', 15, NULL, 'Nettoyage Alèse.' ),
( 9999, 1, 27, '2026-09-25', 13.15, NULL, 'Remplacement taie oreiller ( achat ...)' ),
-- CHAIMA
( 0000, 1, 58, '2026-09-25', 50, NULL, 'Recommandation' ),
-- MALO SOARES
( 9999, 1, 54, '2026-12-02', 150, NULL, 'Perte clef sur organnigramme + clef BAL' );
-- FAKE / TEST ...
/*
INSERT INTO charges ( fk_type_charge, fk_bien, date_emission, montant, file_name, note  ) VALUES
( 7777, 1, '2026-05-01', 500, NULL, 'TEST CHARGE COLLECTIVE #1 - Frigo à changer' ),
( 7777, 1, '2025-11-01', 300, NULL, 'TEST CHARGE COLLECTIVE #2 - Bouchon MAL' ),
( 7777, 1, '2026-11-01', 600, NULL, 'TEST CHARGE COLLECTIVE #3 - Abstract Money' );
*/



-- [ TODO ] - EXCEPTION / FACTURES COLLECTIVES. Aucune saisonnalité. Corrélée au nombre d''occupant. Fractionnable. A considérer telle quelle.'
/*
INSERT INTO charges ( fk_type_charge, fk_bien, fk_location, date_emission, montant, file_name, note  ) VALUES
( ?, 1, DEFAULT, '2025-09-01', 84, NULL, 'Inter Machine à laver. Filtre bouché + Tuyau de vidange non accessible ...' );
*/
ALTER TABLE charges ENABLE TRIGGER ALL;


UPDATE bien SET fk_proprietaire = 50 WHERE id IN ( 1,2,3 );
UPDATE bien SET fk_proprietaire = 72 WHERE id = 4; 




