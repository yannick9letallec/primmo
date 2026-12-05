-- WIP :
	-- DDL / héritage sur entretient ( entretient > equipement, actif, commun, bien ...)
-- TODO :
	-- equipement libre ?
	-- savoir si l'actif est complet en terme d'inventaire locatif nu.
	-- equipement obligatoire ( photo / fact / date achat très importante )
 	-- achat groupé ( ex drone + télécommande ... )
	-- date & garantie
	-- prix_achat > valo
	-- gérer des assurances
		-- indiquer les equipements manquants ( Hors Perso !!) ( par ex. non fait pour S5 : miroir sdb, evier, mitigeur, meuble sous vasque. Rideaux *3 + tringles. )
	-- 

-- USE CASES :
	-- B'n'B / bcp équipement. Passage en nu ?
	-- Inversement

-- A SAISIR :
	-- Cabine Douche SDB / St. G. Appt 1 / Santax
	-- https://www.leroymerlin.fr/produits/cabine-de-douche-l-70-x-l-70-cm-blanc-verre-transparent-city-82579641.html 

SET search_path TO primmo,public;

INSERT INTO	equipement ( id_equipement, fk_categorie_equipement, fk_periodicite, label, vendu_par, marque, reference, numero_serie, prix_achat, puissance_watt, ts_date_achat, est_entretient_obligatoire, note ) VALUES 
( '01JXPXGSPMBXCW299PQ88NN5PJ', 4, NULL, 'Plaque Vitro-Céramique 2 feux', DEFAULT, 'NOVIDOM', 'NODV3000S ( YL-CD3002 )','AMS TAB GC4 20090 0 0 6 5', DEFAULT, 3000, DEFAULT, FALSE, '' ),
( '01JXQJSKF7YYNNXEP1ZJYR3SSB', 3, NULL, 'Radiateur Soufflant', 'Brico Marché', '?', 'IFH01-33H-13', '?', DEFAULT, 3000,DEFAULT, FALSE, 'IPX4.' ),
( '01JXQJZQ9E27DGT8C2K6WRKXDG', 3, NULL, 'Aspirateur', 'Carrefour ?', 'Elsay', 'JL-C3801ZY', '?', DEFAULT, 550, DEFAULT, FALSE, '.' ),
( '01JXQKWXTEDNBPR4JSXGXSH706', 16, NULL, 'VMC Autonome & Permanente', 'Leroy Merlin', 'Sauter', 'ZEMU', 'SDB & Cuisine', DEFAULT, 4, DEFAULT, FALSE, 'N° Garantie : 09 77 42 42 42. www.confort-sauter.com. Débit M3 : 50. 18db. ' ),
( '01JXTH29GV6DXAGS388V7GSRV4', 5, 5, 'Chauffe Eau 100L', '?', 'CICE', 'A861173/861173', '100321390105328', DEFAULT, 1200, DEFAULT, TRUE, 'UF : 416ED. ES-VM100GS-B12MMMW06WWW. 0.6MPa max. IP24' ), 
( '01JXX39YNYMSMMQHTTH0EVW5GE', 5, 4, 'Chauffe Eau 150L' , 'Leroy Merlin ?', 'ARISTON', 'APL 150 VERT 560 STEA MO EU', '30005190123160 0163687', DEFAULT, 2400, DEFAULT, TRUE, 'IP25. 0.6MPa ( 6bar ). Isolation multicouche.' ),
( '01JXX3P6ZFJJFPA36NYPZ8YWCX', 5, 4, 'Chauffe Eau 150L' , 'Leroy Merlin ?', 'EQUATION', '871191', '083730097', DEFAULT, 1800, DEFAULT, TRUE, 'IP25. 0.6MPa ( 6bar )' ), 
( '01JY65P785YH5JNDB0KDTYMPGF', 4, 4, 'Hotte Casquette Murale', 'CDiscount', 'EDISON', 'CEH90477B', '', DEFAULT, 40, DEFAULT, FALSE, '90cm. LED : 1.5W. 477m3 / h max. 61db' ), 
( '01JXWQEKX3NHVFGHJ7Z7METWZ5', 4, NULL, 'Plaque Induction 2 Feux', 'Electro Dépôt', 'VALBERG', '983047 - VH 2 T 007C', '', DEFAULT, 3600, DEFAULT, FALSE, '' ), 
( '01JXQ15PZ1R86GRG2JMTM5T5C8', 2, NULL, 'Cuisinière Electrique Vitro Céramique', '', 'FAGOR', 'FACV1001B', '00305742008723', DEFAULT, 8200, DEFAULT, FALSE, 'Type : 6020CE1 30eMsW. Code Produit : 57420.' ),
( '01JXWNF2Y02WN0J1XQ3V0VC9WT', 4, NULL, 'Frigo + Congélateur Externe', 'But Tours Sud', 'FAR', 'CB2623WDW', '', DEFAULT, 1, DEFAULT, FALSE, '' ),
( '01JXQ1P1KKR7ZCEGKC0BWW4C1K', 4, 4, 'Hotte', 'KLARSTEIN', 'KLARSTEIN', 'Monumenta', DEFAULT, DEFAULT, 1, DEFAULT, FALSE, '' ), 
( '01JXQ25CJ11DVEFV44W7QN90SW', 7, NULL, 'Sèche Serviette', 'CASTORAMA', 'GoodHome', 'Solna', DEFAULT, DEFAULT, 1500, DEFAULT, FALSE, '' ),
( '01JXQ57GWCRMF4HTXM1J930Y62', 4,  NULL, 'Plaque Vitro Céramique ( 4 feux )',  DEFAULT,  'COOKE & LEWIS',  '?',  '?',  DEFAULT,  6000,  DEFAULT,  FALSE, '' ),
( '01JXWQ6VPWN63RX78QEQRPXM69',  4,  4,  'Hotte',  'Electro Dépôt',  'VALBERG', '981892 - FIH 60 MK 302C',  '',  DEFAULT, 300, DEFAULT, FALSE, '' ),
( '01JXTGHW5HEJYM88RCB9T1VZER', 4,  NULL, 'Frigidaire avec Petit congélateur intégré', '?', 'Hisense', '', '', DEFAULT, 1, DEFAULT, FALSE, 'Compresseur : NO100YVL, n°série : 31133174. R600a Cyclopentane. ' ),
( '01JXQ5K3S32GPT704K1FHTYW9B', 4, NULL, 'Frigo & Congelateur', DEFAULT, 'Vedette', 'Annapurna', 'RF360-1C01A-00VEE1 A3054 053172', DEFAULT, 1, DEFAULT, FALSE, '' ), 
( '01JY66R57Z6M7W8WNVCZ2HF4ME', 5, NULL, 'Radiateur Inertie Céramique', '?', 'CONCORDE', 'Belaroc', '421AA6128C00', DEFAULT, 1, DEFAULT, FALSE, '' ), 
( '01JY67TE11YQEWAK5TSBDSRH3Y', 15, NULL, 'Pompe d''Evacuation', '?', 'SPID''O', 'CDW-400-STORM', '421AA6128C00', DEFAULT, 400, DEFAULT, FALSE, '7000l/h max. Type raccord : M40/49. IP8.' ), 
( '01JY683YZM6N3X12HP0WM6KN5N', 5, NULL, 'Luminaire Applique Murale', 'IKEA', 'IKEA', 'VAGLANGD', '10937', DEFAULT, 10, DEFAULT, FALSE, '' ), 
( '01JY688TS6XTRD77K97XF1D4WF', 14, NULL, 'Radiateur Bain Huile', 'LIDL', 'Silver Crest', 'SOR 2400 D2', '', DEFAULT, 2400, DEFAULT, FALSE, 'IAN 338590_2001' ),
( '01JY68GRDMJ7EV2N2NJJHZPEK9', 4, 4, 'Frigo Top', 'Brico Dépôt ( Tours SUD )', 'VALBERG', 'Réfrigirateur Compact', '( ref modèle : 977328 ) 977328_TT 4* 102 E W742C', DEFAULT,  139000, DEFAULT, FALSE, 'C° Annuelle' ),
( '01JY6Z8A5S2A5CJ5GJM8NW601E', 2, NULL, 'Spot Extérieur ( PIR )', 'Leroy Merlin Tours Nord', 'STEINEL', 'XLED ONE Sensor ', '636831', DEFAULT, 23.5, DEFAULT, FALSE, 'T° Lumière : 3000K. Durée de vie : 50000h. IP44. ' ), 
( '01JY700DR5RPNR8W73A1A5MZBE', 2, NULL, 'Appliques Murales', 'IKEA', 'IKEA', 'SOLKLINT ', '', DEFAULT, 10, DEFAULT, FALSE, '' ), 
( '01JY7065CSBNFXW1XYMGKCZ71S', 14, NULL, 'Plafonnier Suspendu ( 3 corps )', 'IKEA', 'IKEA', 'HOGVIND', '', DEFAULT, 40, DEFAULT, FALSE, '' ), 
( '01JYBP2D5ZCCAFW4SZQHW6DC2W', 14, NULL, 'Sèche Serviette ( + Soufflerie )', '?', 'Worldsat', '?', 'DAW1500WT152DT', DEFAULT, 1500, DEFAULT, FALSE, 'IP24. Norme Installation : C15-100.' ),
( '01JYXNHH990HMW8YT4A7Y7807B', 16, NULL, 'VMC Hygro A & B', 'Dupont VMC ( poseur )', 'NATHER', 'Infinity', 'N°73/01-CHY5-2283', DEFAULT, 45.5, DEFAULT, FALSE, 'IPX2.' ), 
( '01JYXNS1GJVS7DM30BGA23XE62', 5, NULL, 'CHAUFFE EAU 100L', 'Récup ( Origine : Thouars 1er )', 'OLYMPIC', '861137', '034450858', DEFAULT, 1200, DEFAULT, FALSE, '0.6MPa max. N° Constructeur NF : 416.' ), 
( '01JYXPETYP4WVYCDEBSJFTSDGR', 5, NULL, 'Luminaire ( Applique murale à détecction de présence )', 'Castorama ?', 'COLOURS', 'Ops ( GPCL-RYE30 )', '3663602802747', DEFAULT, 13, DEFAULT, FALSE, '0.6MPa max. N° Constructeur NF : 416.' ), 
( '01K0YQ8QZ7W0RDEXMZYBTR80YN', 5, NULL, 'Radiateur Electrique', 'Castorama ?', 'Blyss', 'HE10FT', '20W4401946', DEFAULT, 1000, DEFAULT, FALSE, 'IP24' ),
( '01K0YQK6YPG17W928GW6W14Z14', 16, NULL, 'VMC Murale ( extraction ) & A commande', '?', '?', DEFAULT, DEFAULT, DEFAULT, 40, DEFAULT, FALSE, '' ),
( '01K0YQT4A7W5M6FTY716H4VJ5C', 7, NULL, 'Cabine de douche', 'Castorama ?', 'Aurlane ?', '?', '?', DEFAULT, DEFAULT, DEFAULT, FALSE, '1er prix LM ou Casto. 70*70*220' ),
( '01K0YQXDHN9Y9R8VPR9GXG1DGA', 4, NULL, 'Machine à laver', '?', 'Vedette', 'VLT5111W', '?', DEFAULT, DEFAULT, DEFAULT, FALSE, '' ),
( '01K0YR19GXHZHPB3F8WB8WTRVD', 4, NULL, 'Frigo TOP', '?', 'COLDIS', 'COTTF90A+ ( XR-10 )', '?', DEFAULT, 500, DEFAULT, FALSE, '90L. Gaz frio : R600s. Mousse isolante : cyclopenthane. Congélateur : 2 kg.' ),
( '01K1JH2EM345ZQX5PWEV936A4G', 5, NULL, 'Radiateur Fonte Aluminium ( Bain Huile )', '?', 'King Fisher / Firenze Plus', 'FUD 0610F', '?', DEFAULT, 1000, DEFAULT, FALSE, '' ),
( '01K3QSJ5AYFV3RG646SVBM8A5G', 5, NULL, 'Luminaire Applique Murale ( sdb )', 'WELDOM ( Montlouis )', 'INSPIR', 'Vilni', 'w42-600MM-N', DEFAULT, 6, DEFAULT, FALSE, 'IP25' ),
( '01K3QST9HFNPVEGN1XFKHNY0PF', 4,  NULL, 'Frigidaire avec Petit congélateur intégré', 'BOULANGER ( Web )', 'Hisense', 'RT161D4ABE', '', DEFAULT, 500, DEFAULT, FALSE, 'Congélateur 28L. Frigo 96L. 36db. 163 kWh/annum. Froid statique. WEB : https://hisense.fr/produit/refrigerateur-double-porte-rt161d4ade-copie' ),
( '01K3R178Q5AQ2HZXQAHRPTDEG7', 7, NULL, 'Paroi de douche', 'LM Tours Sud', '?', 'EASY PROFIL', '?', DEFAULT, DEFAULT, DEFAULT, FALSE, '2 partie : verre + profil. chrome. ( 97.5 .. 100.5 ). 3276007235685 83631041 et 3276007236347 83631107' )
ON CONFLICT ( id_equipement ) DO update set ( fk_categorie_equipement, label, vendu_par, marque, reference, numero_serie, prix_achat, puissance_watt, ts_date_achat, note ) = 
	( excluded.fk_categorie_equipement, excluded.label, excluded.vendu_par, excluded.marque, excluded.reference, excluded.numero_serie, excluded.prix_achat, excluded.puissance_watt, excluded.ts_date_achat, excluded.note ) ;


INSERT INTO	equipement ( id_equipement, fk_categorie_equipement, fk_periodicite, label, vendu_par, marque, reference, numero_serie, prix_achat, puissance_watt, ts_date_achat, ts_date_mise_en_service, est_entretient_obligatoire, note ) VALUES 
( '01K86HCSV6CCTEH47AY9MMVRAE', 5, NULL, 'Chauffe Eau 200L', 'FIFI37 / LBC', 'Legallais', 'LC200 B IRU', '540592320023', 100, 2400, '2025-10-22', '2025-10-23', FALSE, 'IPX4. 0.6MPa. Date Fabrication : 06/08/2022. Fourni avec un joint de rechange et une anode neuve.' ),
( '01K86P24YQSP4QHYEFM74BZFG8', 14, NULL, 'GTL', 'Leroy Meriln ToursSud', 'Schneider', 'Resi 9', '73881325', 105, default, '2025-09-05', '2025-09-15', FALSE, '' )
ON CONFLICT ( id_equipement ) DO update set ( fk_categorie_equipement, label, vendu_par, marque, reference, numero_serie, prix_achat, puissance_watt, ts_date_achat, ts_date_mise_en_service, note ) = 
	( excluded.fk_categorie_equipement, excluded.label, excluded.vendu_par, excluded.marque, excluded.reference, excluded.numero_serie, excluded.prix_achat, excluded.puissance_watt, excluded.ts_date_achat, excluded.ts_date_mise_en_service, excluded.note ) ;


-- chaudière
INSERT INTO equipement ( id_equipement, fk_categorie_equipement, fk_periodicite, label, vendu_par, marque, reference, numero_serie, prix_achat, ts_date_achat, est_entretient_obligatoire, est_commun, note )
VALUES  
( '01JXWWAZ8JCDA7JPDJB51AFK6G', 5, 4, 'Chaudière Gaz Haute Performance', 'Bonnargent SARL', 'VAILLANT', 'EcoCompact Senso COMFORT VRC72Of/2', '212226 / 0020260929 / 0953009714NS ( ou 5 )', DEFAULT, DEFAULT, TRUE, TRUE, '' )
ON CONFLICT ( id_equipement ) DO NOTHING;


INSERT INTO equipement ( 
id_equipement, fk_categorie_equipement, fk_periodicite, label, vendu_par, marque, reference, numero_serie, prix_achat, ts_date_achat, est_entretient_obligatoire, note 
) VALUES 
( '01JXQ03S82SMN9W2JR3F0PS8J5', 3, NULL, 'Multitool', 'Leroy Merlin', 'Ryobi', 'R18MT Type 2', DEFAULT, DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQ0BWR7KXSG4VVP34DEJGT9', 7, NULL, 'WC', 'Castorama', 'GoodHome', 'Cavally / 3663602690467', DEFAULT, DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQ0KR3NC9R8TPKYVM4MSD63', 7, NULL, 'Cabine de douche', 'Castorama', 'Aurlane', 'CAB266', DEFAULT, DEFAULT, DEFAULT, FALSE, '90*115*220' ),
( '01JXQ10C698DRKWA92HYMN7YJA', 2, NULL, 'Tête de Lit', 'IKEA', 'IKEA', 'MANDAL', DEFAULT, DEFAULT, DEFAULT, FALSE, 'Tablette enlevées, stockées dans la comble atelier' ),
( '01JXQ1G23E413BBTGS7NDGA919', 2, NULL, 'Meuble Haut Cuisine', 'IKEA', 'IKEA', 'GODMORGON', DEFAULT, DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQ1YAX44N1RCE3BFSY8H7XY', 4, NULL, 'Aspirateur', 'LIDL ?', 'PHILIPS', '2000 series ( xb2142 / xb2140 / xb2125 / xb2123 / xb2122 )', DEFAULT, DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQ2DVCB53ADVW3V7EN4TP72', 16, NULL, 'VMC Simple Flux Hygrovariable', 'Brico Dépôt', 'V*Til''air', 'Basse Conso Hygrovariable', DEFAULT, DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQ2M1PZXKP4XN6G1T46B89R', 16, NULL, 'VMC Simple Flux Hygrovariable', 'Brico Dépôt', 'V*Til''air', 'Basse Conso Hygrovariable', DEFAULT, DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQ2PSN70NBPV4W6X6X0MS9S', 16, NULL, 'VMC Simple Flux Hygrovariable', 'Brico Dépôt', 'V*Til''air', 'Basse Conso Hygrovariable', DEFAULT, DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQ2SEH3ARHYHM57G6NG5SJ2', 16, NULL, 'VMC Simple Flux Hygrovariable', 'Brico Dépôt', 'V*Til''air', 'Basse Conso Hygrovariable', DEFAULT, DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQ2WAJCXNH0067C72F7CZEW', 2, NULL, 'Plan de Travail Cuisine', 'Leroy Merlin', 'SO Panneaux', '3428350071568', DEFAULT, DEFAULT, DEFAULT, FALSE, 'Plan de Travail Acacia Huilé Teck. Lamellé collé abouté. Joints droits ( 36 * 650 * 2500 )' ),
( '01JXQ33Y9SP12QQG76C25ZVQ5T', 2, NULL, 'Snack Salon', 'Leroy Merlin', 'SO Panneaux', '3428350071568', DEFAULT, DEFAULT, DEFAULT, FALSE, 'Plan de Travail Acacia Huilé Teck. Lamellé collé abouté. Joints droits ( 36 * 650 * 2500 )' ),
( '01JXQ4SPSNHR8V9MXYB0PHF57C', 4, 4, 'Machine à Laver ( 4 kg / )', DEFAULT, 'CANDY', 'Aqua 1142DRE/2-S', '3101125221430167', DEFAULT, DEFAULT, FALSE, '80db. 35L / cycle. N° Garantie : 0805373086 ( gratuit )' ),
( '01JXQGW0QVTK3BNFXA5EEW7YS2', 2, NULL, 'Commode', 'IKEA Tours', 'IKEA', '?', '?', DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQH0CYDEVEW8ENDHPKARQT7', 2, NULL, 'Mezzanine', 'IKEA Tours', 'IKEA', 'STORA', '', DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQH1TVCTFS1XPTQAY4CKSCN', 2, NULL, 'Canapé Cuir 2 places', 'IKEA Tours', 'IKEA', 'LANDSKRONA', '?', DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQH5GGYS33WBE7P8QMM3B28', 2, NULL, 'Bureau Assis - Debout', 'IKEA Tours', 'IKEA', 'MITTZON', '?', DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQH7Z9YEQ6Z6GVASG5ZFK6P', 2, NULL, 'Etagère Métallique Noire', 'Maison du Monde ?', '', '', '', DEFAULT, DEFAULT, FALSE, 'Achat à un particulier / LeBonCoin' ),
( '01JXQJ2DCRFW0406FARCGD0DTY', 2, NULL, 'Table basse rouge à roulettes', 'IKEA Tours', 'IKEA', '?', '?', DEFAULT, DEFAULT, FALSE, '' ),
( '01JXQHJHB9NWTNM18QKVZ8DDKK', 3, NULL, 'Nettoyeur Vapeur', 'LIDL', 'SilverCrest', 'SDR 1100 C3', '?', DEFAULT, DEFAULT, FALSE, 'IAN 330186_1907' ),
( '01JXQJKVVJWE7DN2VMYY72YVDK', 15, NULL, 'MITIGEUR', 'LIDL', 'K & H Sanitary Gmbh', 'SDR 1100 C3', '?', DEFAULT, DEFAULT, FALSE, 'IAN 336839_2001' ),
( '01JXTHC0152EJV5VT5SV4H49VD', 17, NULL, 'Rideaux + Tringles', '?', '?', '?', '', DEFAULT, DEFAULT, FALSE, 'Rideaux Thermiques & Occultants ( *4, 1 paire par fenêtre ).' ),
( '01JXWMXEB3P0MAPEEXMEX6KWZK', 7, NULL, 'Parois de douche', 'Leroy Merlin ?', 'SENSEA', 'ESS-AE8090-W-P ou ESS-AE8090-C-C', '', DEFAULT, DEFAULT, FALSE, '' ),
( '01JXWP7ERVKC5PXW3X6JM2SA64', 7, NULL, 'Paroi Baignoire', '?', 'KingFord', 'Pare Baignoire RElevable reversible ( 1142324 )', '', DEFAULT, DEFAULT, FALSE, 'SAS Element de la maison, 24 rue Auguste Chabrières, 75015 Paris' ),
( '01JXWPN83TTDNKM95JBKEFDPPP', 7, NULL, 'Cabine de Douche', '?', 'GoodHome', '5059340060040 ou 5059340130545 ou 5059340130569 ou 3663602487425 ou 5059340060057', '', DEFAULT, DEFAULT, FALSE, '' ),
( '01JY659CMWNG3S6KS59TQYFF9Y', 13, NULL, 'Passerelle Domotique', 'LIDL', 'SilverCrest', 'SGWZ 1 B2', '', DEFAULT, DEFAULT, FALSE, 'IAN 410861_2110' ),
( '01JY65FP3W25QJTTFKTTEXDH99', 1, NULL, 'Lampe ( plafonnier )', 'ACTION', 'LSC', 'Smart Connect', '', DEFAULT, DEFAULT, FALSE, 'App + www.lsc-smartconnect.com' ),
( '01JY667T6KV435YMS1RJ2MTS25', 15, NULL, 'Evier', '?', 'COOKE & LEWIS', '3663602901105', '3663602901105', DEFAULT, DEFAULT, FALSE, 'Fixé avec aggrafes ( *6 ). Mousse de jonction.' ),
( '01JY66HR0Y79FS689C8AEXQWXK', 2, NULL, 'Table Extensible Cuisine', 'CONFORAMA Tours SUD', 'CONFORAMA', 'Orlando extd Dining Table', '636831', DEFAULT, DEFAULT, FALSE, '' ),
( '01JY672CEQSBQ7P7XCYAEWQFNP', 2, NULL, 'Etagère Métallique', 'Mr Bricolage / Bricôt Marché ( Argenton )', 'ALTONA', 'Modulorack', 'R40*90/5/175 GC', DEFAULT, DEFAULT, FALSE, '5 plateaux. 180*90*40cm. 5 plateau superposés ou mode établis ( côte à côte )' ),
( '01JY6YQBGH2QJF968WSX12YDPQ', 14, NULL, 'Caméra Extérieure Solaire Wifi.', '?', 'CloudEdge', 'battery camera', 'C1008460-BC0024WHIG-FX', DEFAULT, DEFAULT, FALSE, 'Micro-SD. PIR.' ),
( '01JY6ZNN63M7TQ6BV1QEEK6JWD', 8, NULL, 'Revetement Sol', 'Castorama', 'TARKETT', 'Starfloor Click Ultimate', '', DEFAULT, DEFAULT, FALSE, '' ),
( '01JY70EBMHT3GYJHX7RTEKPEWE', 2, NULL, 'Cuisine ( meubles )', '', 'DELINIA', '?', 'B100 AB', DEFAULT, DEFAULT, FALSE, '' ),
( '01JY70MFHV6D6B2Q3BZNTFF0Q4', 2, NULL, 'DRONE', 'FNAC Tours', 'DJI', 'Mini 2( MT2PD )', '5DXCJBB1A31ECZ', DEFAULT, DEFAULT, FALSE, 'Avec accessoires : Pochette transport, Télécommande, 2 batteries, Chargeur multiple.' ),
( '01K25F97SDKETY5DYTTW15EDVC', 15, NULL, 'MITIGEUR', 'IKEA', 'IKEA', 'VOXNAN', '?', DEFAULT, DEFAULT, FALSE, 'Mitigeur Thermostatique Chromé. Bonne Affaire IKEA.' ),
( '01K25FQBH58RZHB21J9K3RKZ5F', 15, NULL, 'Kit Douche ( support / pommeau )', '?', 'Good Home', 'selenga', '?', DEFAULT, DEFAULT, FALSE, 'Garantie 5 ans. 4-9l / min.' ),
( '01K25FW68M5D6H7Y406Y0BE6XE', 9, NULL, 'Dalles Murales Etanches', '?', 'Dumaplast', 'Dumawall+', 'Gloss B56', DEFAULT, DEFAULT, FALSE, 'Garantie 10 ans. 5mm * 375mm * 650mm.' ),
( '01K25G38H86N9J5NSRVT5MPXEA', 15, NULL, 'Receveur Douche 80 * 100', '?', 'REMIX', 'Light', '87683855', DEFAULT, DEFAULT, FALSE, '' ),
( '01KFBZQR6B6H50BSZ0J43JDTP3', 4, NULL, 'Machine à Laver 7kg', 'ELECTRO DEPOT', 'VALBERG', 'WF 714 A W566C', '', 269.98, '2023-06-27', FALSE, '7KG' ),
( '01KFC00VFH7CFNN3QRCD2Z2ZQ0', 4, NULL, 'Sèche Linge', 'ELECTRO DEPOT', 'BEKO', 'DBED10GWS', '', 379.00, '2023-06-27', FALSE, '10KG' ),
( '01KFC06P54N36D0854N3T6ZS3S', 4, NULL, 'Machine à Laver 8kg', 'ELECTRO DEPOT', 'VALBERG', '814 A-10 S566C2', '', 284.50, '2026-01-13', FALSE, '8KG. Avec livraison et mise en service.' ),
( '01KFC0JHK5S3R3RD5TJKMH10FN', 4, NULL, 'Plaque de cuisson induction ( 2 feux )', 'IKEA Tours', 'IKEA', 'VALBILDAD', '', 159.00, '2026-01-08', FALSE, 'Achat en bonne affaire. Garantie 2 ans. Prix normal : 239 €. Id Produit : 851264286' ),
( '01KFC0VGTDDD3SMR0F890W49EW', 4, NULL, 'Frigo combiné Congello', 'IKEA Tours', 'IKEA', 'VINDAS', '', 299.00, '2026-01-08', FALSE, 'Achat en bonne affaire. Garantie 2 ans. Prix normal : 599 €. Id Produit : 851287090' ),
( '01KFC0ZQN9C9WE64HDYZQ5A59W', 4, NULL, 'FOUR', 'IKEA Tours', 'IKEA', 'MATTRADITION', '', 139.00, '2026-01-08', FALSE, 'Achat en soldes. Garantie 5 ans. Prix normal : 278 €. EAN : 80411724' ),
( '01KFC1CN134E5XF2MV67XXB6C2', 4, NULL, 'HOTTE', 'IKEA Tours', 'IKEA', 'MATTRADITION', '', 139.00, '2026-01-08', FALSE, 'Achat en soldes. Garantie 5 ans. Prix normal : 278 €. EAN : 70389144' )
ON CONFLICT ( id_equipement ) DO NOTHING;



INSERT INTO equipement_suivi_etat ( fk_equipement, fk_etat_equipement, note ) VALUES
( '01JXPXGSPMBXCW299PQ88NN5PJ', 1, '' ),
( '01JXQ03S82SMN9W2JR3F0PS8J5', 3, '' ),
( '01JXQ0BWR7KXSG4VVP34DEJGT9', 2, '' ),
( '01JXQ0KR3NC9R8TPKYVM4MSD63', 1, '' ),
( '01JXQ10C698DRKWA92HYMN7YJA', 1, '' ),
( '01JXQ15PZ1R86GRG2JMTM5T5C8', 1, '' ),
( '01JXQ1G23E413BBTGS7NDGA919', 1, '' ),
( '01JXQ1P1KKR7ZCEGKC0BWW4C1K', 1, '' ),
( '01JXQ1YAX44N1RCE3BFSY8H7XY', 1, '' ),
( '01JXQ25CJ11DVEFV44W7QN90SW', 1, '' ),
( '01JXQ2DVCB53ADVW3V7EN4TP72', 1, '' ),
( '01JXQ2M1PZXKP4XN6G1T46B89R', 1, '' ),
( '01JXQ2PSN70NBPV4W6X6X0MS9S', 1, '' ),
( '01JXQ2SEH3ARHYHM57G6NG5SJ2', 1, '' ),
( '01JXQ2WAJCXNH0067C72F7CZEW', 1, '' ),
( '01JXQ33Y9SP12QQG76C25ZVQ5T', 1, '' ),
( '01JXQ4SPSNHR8V9MXYB0PHF57C', 1, 'Servie uniquement avec Mr Bernardini' ),
( '01JXQ57GWCRMF4HTXM1J930Y62', 1, 'Servie uniquement avec Mr Bernardini' ),
( '01JXQ5K3S32GPT704K1FHTYW9B', 1, '' ),
( '01JXQGW0QVTK3BNFXA5EEW7YS2', 1, '' ),
( '01JXQH0CYDEVEW8ENDHPKARQT7', 1, '' ),
( '01JXQH1TVCTFS1XPTQAY4CKSCN', 1, '' ),
( '01JXQH5GGYS33WBE7P8QMM3B28', 1, '' ),
( '01JXQH7Z9YEQ6Z6GVASG5ZFK6P', 1, '' ),
( '01JXQJ2DCRFW0406FARCGD0DTY', 1, '' ),
( '01JXQHJHB9NWTNM18QKVZ8DDKK', 2, '' ),
( '01JXQJKVVJWE7DN2VMYY72YVDK', 2, '' ),
( '01JXQJSKF7YYNNXEP1ZJYR3SSB', 3, '' ),
( '01JXQJZQ9E27DGT8C2K6WRKXDG', 3, '' ),
( '01JXQKWXTEDNBPR4JSXGXSH706', 1, '' ),
( '01JXTGHW5HEJYM88RCB9T1VZER', 1, '' ),
( '01JXTH29GV6DXAGS388V7GSRV4', 3, 'Détartrage Réalisé par YLT 07/2021.' ),
( '01JXTHC0152EJV5VT5SV4H49VD', 1, '' ),
( '01JXWMXEB3P0MAPEEXMEX6KWZK', 2, 'Supports roulettes à changer / reblanchir ( esthétique )' ),
( '01JXWNF2Y02WN0J1XQ3V0VC9WT', 1, '' ),
( '01JXWP7ERVKC5PXW3X6JM2SA64', 1, '' ),
( '01JXWPN83TTDNKM95JBKEFDPPP', 1, '' ),
( '01JXWQ6VPWN63RX78QEQRPXM69', 1, '' ),
( '01JXWQEKX3NHVFGHJ7Z7METWZ5', 3, '' ),
( '01JXWWAZ8JCDA7JPDJB51AFK6G', 1, '' ),
( '01JXX39YNYMSMMQHTTH0EVW5GE', 1, '' ),
( '01JXX3P6ZFJJFPA36NYPZ8YWCX', 3, '' ),
( '01JY659CMWNG3S6KS59TQYFF9Y', 1, '' ),
( '01JY65FP3W25QJTTFKTTEXDH99', 1, '' ),
( '01JY65P785YH5JNDB0KDTYMPGF', 1, '' ),
( '01JY667T6KV435YMS1RJ2MTS25', 1, '' ),
( '01JY66HR0Y79FS689C8AEXQWXK', 1, '' ),
( '01JY66R57Z6M7W8WNVCZ2HF4ME', 1, '' ),
( '01JY672CEQSBQ7P7XCYAEWQFNP', 1, '' ),
( '01JY67TE11YQEWAK5TSBDSRH3Y', 1, '' ),
( '01JY683YZM6N3X12HP0WM6KN5N', 1, '' ),
( '01JY688TS6XTRD77K97XF1D4WF', 1, '' ),
( '01JY68GRDMJ7EV2N2NJJHZPEK9', 1, '' ),
( '01JY6YQBGH2QJF968WSX12YDPQ', 1, '' ),
( '01JY6Z8A5S2A5CJ5GJM8NW601E', 1, '' ),
( '01JY6ZNN63M7TQ6BV1QEEK6JWD', 1, 'Neuf. Achat pour toute la surface du 2ème étage de la maison de ML.' ),
( '01JY700DR5RPNR8W73A1A5MZBE', 1, '' ),
( '01JY7065CSBNFXW1XYMGKCZ71S', 1, '' ),
( '01JY70EBMHT3GYJHX7RTEKPEWE', 4, '' ),
( '01JY70MFHV6D6B2Q3BZNTFF0Q4', 1, '' ),
( '01JYBP2D5ZCCAFW4SZQHW6DC2W', 1, '' ),
( '01JYXNHH990HMW8YT4A7Y7807B', 2, '' ),
( '01JYXNS1GJVS7DM30BGA23XE62', 3, '' ),
( '01JYXPETYP4WVYCDEBSJFTSDGR', 1, '' ),
( '01K0YQ8QZ7W0RDEXMZYBTR80YN', 2, '' ),
( '01K0YQK6YPG17W928GW6W14Z14', 3, '' ),
( '01K0YQXDHN9Y9R8VPR9GXG1DGA', 4, '' ),
( '01K0YR19GXHZHPB3F8WB8WTRVD', 2, '' ),
( '01K1JH2EM345ZQX5PWEV936A4G', 2, '' ),
( '01K25F97SDKETY5DYTTW15EDVC', 1, '' ),
( '01K25FQBH58RZHB21J9K3RKZ5F', 1, '' ),
( '01K25FW68M5D6H7Y406Y0BE6XE', 1, '' ),
( '01K25G38H86N9J5NSRVT5MPXEA', 1, '' ),
( '01K3QSJ5AYFV3RG646SVBM8A5G', 1, '' ),
( '01K3QST9HFNPVEGN1XFKHNY0PF', 1, '' ),
( '01K3R178Q5AQ2HZXQAHRPTDEG7', 1, '' ),
( '01K86HCSV6CCTEH47AY9MMVRAE', 1, '' ),
( '01K86P24YQSP4QHYEFM74BZFG8', 1, '' ),
( '01KFBZQR6B6H50BSZ0J43JDTP3', 1, '' ),
( '01KFC00VFH7CFNN3QRCD2Z2ZQ0', 1, '' ),
( '01KFC06P54N36D0854N3T6ZS3S', 1, '' ),
( '01KFC0JHK5S3R3RD5TJKMH10FN', 1, '' ),
( '01KFC0VGTDDD3SMR0F890W49EW', 1, '' ),
( '01KFC0ZQN9C9WE64HDYZQ5A59W', 1, '' ),
( '01KFC1CN134E5XF2MV67XXB6C2', 1, '' )
ON CONFLICT ( id_suivi ) DO NOTHING;


INSERT INTO equipement_association_actif ( fk_equipement, fk_actif, ts_date_debut, quantite, note ) VALUES
( '01K0YQ8QZ7W0RDEXMZYBTR80YN', 11, '2022-01-01', 2, '' ),
( '01K1JH2EM345ZQX5PWEV936A4G', 9, '2022-01-01', 2, '1 présent à l''achat. 1 acheté sur le bon coin ( 1500 W ). Vérifier si pb installation éléctrique, c''est le 2nd radiateur dont la sonde casse. AU même endroit ... ' )
ON CONFLICT ( id_association_equipement ) DO NOTHING;


INSERT INTO equipement_association_actif ( fk_equipement, fk_actif, ts_date_debut, note ) VALUES
( '01JXPXGSPMBXCW299PQ88NN5PJ', 9, '2021-07-01', '' ),
( '01JXQ03S82SMN9W2JR3F0PS8J5', 37, DEFAULT, '' ),
( '01JXQ0BWR7KXSG4VVP34DEJGT9', 12, '2021-12-01', '' ),
( '01JXQ0KR3NC9R8TPKYVM4MSD63', 28, '2025-02-01', '' ),
( '01JXQ10C698DRKWA92HYMN7YJA', 28, '2025-02-01', '' ),
( '01JXQ15PZ1R86GRG2JMTM5T5C8', 27, '2024-07-01', '' ),
( '01JXQ1G23E413BBTGS7NDGA919', 28, '2025-02-01', '' ),
( '01JXQ1P1KKR7ZCEGKC0BWW4C1K', 28, '2025-02-01', '' ),
( '01JXQ1YAX44N1RCE3BFSY8H7XY', 37, '2025-01-01', '' ),
( '01JXQ25CJ11DVEFV44W7QN90SW', 9, '2021-12-01', '' ),
( '01JXQ2DVCB53ADVW3V7EN4TP72', 28, '2025-02-01', '' ),
( '01JXQ2M1PZXKP4XN6G1T46B89R', 26, '2025-01-01', '' ),
( '01JXQ2PSN70NBPV4W6X6X0MS9S', 27, '2024-07-01', '' ),
( '01JXQ2SEH3ARHYHM57G6NG5SJ2', 29, '2025-09-01', '' ),
( '01JXQ2WAJCXNH0067C72F7CZEW', 27, '2025-02-01', '' ),
( '01JXQ33Y9SP12QQG76C25ZVQ5T', 28, '2025-02-01', '' ),
( '01JXQ4SPSNHR8V9MXYB0PHF57C', 12, '2021-10-25', '' ),
( '01JXQ57GWCRMF4HTXM1J930Y62', 12, '2021-10-25', '' ),
( '01JXQ5K3S32GPT704K1FHTYW9B', 12, '2021-10-25', '' ),
( '01JXQGW0QVTK3BNFXA5EEW7YS2', 12, '2022-04-01', '' ),
( '01JXQH0CYDEVEW8ENDHPKARQT7', 12, '2022-04-01', '' ),
( '01JXQH1TVCTFS1XPTQAY4CKSCN', 12, '2022-04-01', '' ),
( '01JXQH5GGYS33WBE7P8QMM3B28', 12, '2022-04-01', '' ),
( '01JXQH7Z9YEQ6Z6GVASG5ZFK6P', 12, '2022-10-01', '' ),
( '01JXQJ2DCRFW0406FARCGD0DTY', 12, '2022-10-01', '' ),
( '01JXQHJHB9NWTNM18QKVZ8DDKK', 14, '2022-10-01', '' ),
( '01JXQJKVVJWE7DN2VMYY72YVDK', 9, '2021-09-03', '' ),
( '01JXQJSKF7YYNNXEP1ZJYR3SSB', 37, '2021-09-03', '' ),
( '01JXQJZQ9E27DGT8C2K6WRKXDG', 20, '2023-12-01', '' ),
( '01JXQKWXTEDNBPR4JSXGXSH706', 10, '2025-05-01', '' ),
( '01JXTGHW5HEJYM88RCB9T1VZER', 9, '2021-07-01', '' ),
( '01JXTH29GV6DXAGS388V7GSRV4', 9, '9999-12-31', 'Présent à l''achat.' ),
( '01JXTHC0152EJV5VT5SV4H49VD', 9, '2021-07-01', '' ),
( '01JXWMXEB3P0MAPEEXMEX6KWZK', 9, '2021-07-01', '' ),
( '01JXWP7ERVKC5PXW3X6JM2SA64', 55, '2023-12-01', '1er étage : SDB Baignoire' ),
( '01JXWPN83TTDNKM95JBKEFDPPP', 12, '2021-07-01', '' ),
( '01JXWQ6VPWN63RX78QEQRPXM69', 10, '2025-05-01', '' ),
( '01JXWQEKX3NHVFGHJ7Z7METWZ5', 10, '2025-05-01', '' ),
( '01JXWNF2Y02WN0J1XQ3V0VC9WT', 50, '2023-12-01', '1 en cuisine, 1 dans le renfoncement ( arrière cuisine )' ),
( '01JXX39YNYMSMMQHTTH0EVW5GE', 12, '2022-04-01', '' ),
( '01JXX3P6ZFJJFPA36NYPZ8YWCX', 11, '9999-12-31', 'Présent à l''achat. Installé en cave.' ),
( '01JY65FP3W25QJTTFKTTEXDH99', 9, '2025-07-01', 'Plafonniere Salon' ),
( '01JY65P785YH5JNDB0KDTYMPGF', 50, '2023-12-01', '' ),
( '01JY667T6KV435YMS1RJ2MTS25', 10, '2025-05-01', '' ),
( '01JY66HR0Y79FS689C8AEXQWXK', 50, '2023-12-01', '' ),
( '01JY66R57Z6M7W8WNVCZ2HF4ME', 10, '2025-05-01', '' ),
( '01JY67TE11YQEWAK5TSBDSRH3Y', 21, '2025-05-01', '' ),
( '01JY683YZM6N3X12HP0WM6KN5N', 10, '2025-05-01', '' ),
( '01JY688TS6XTRD77K97XF1D4WF', 31, '2024-01-01', '' ),
( '01JY68GRDMJ7EV2N2NJJHZPEK9', 10, '2025-05-01', '' ),
( '01JY6Z8A5S2A5CJ5GJM8NW601E', 23, '2022-01-01', '' ),
( '01JY6ZNN63M7TQ6BV1QEEK6JWD', 5, '2023-12-01', '' ),
( '01JY6ZNN63M7TQ6BV1QEEK6JWD', 6, '2023-12-01', '' ),
( '01JY6ZNN63M7TQ6BV1QEEK6JWD', 7, '2023-12-01', '' ),
( '01JY70EBMHT3GYJHX7RTEKPEWE', 27, '2023-12-01', '' ),
( '01JY70MFHV6D6B2Q3BZNTFF0Q4', 14, '2023-12-01', '' ),
( '01JYBP2D5ZCCAFW4SZQHW6DC2W', 12, '2021-10-25', '' ),
( '01JYXNHH990HMW8YT4A7Y7807B', 29, '2025-09-01', '' ),
( '01JYXNS1GJVS7DM30BGA23XE62', 29, '2025-09-01', '' ),
( '01JYXPETYP4WVYCDEBSJFTSDGR', 9, '2025-09-01', '' ),
( '01K0YQK6YPG17W928GW6W14Z14', 11, '2010-01-01', '' ),
( '01K0YQXDHN9Y9R8VPR9GXG1DGA', 11, '2010-01-01', 'Dans la SDB. Négo départ locataire.' ),
( '01K0YR19GXHZHPB3F8WB8WTRVD', 11, '2010-01-01', '' ),
( '01K25F97SDKETY5DYTTW15EDVC', 29, '2025-09-01', '' ),
( '01K25FQBH58RZHB21J9K3RKZ5F', 29, '2025-09-01', '' ),
( '01K25FW68M5D6H7Y406Y0BE6XE', 29, '2025-09-01', '' ),
( '01K25G38H86N9J5NSRVT5MPXEA', 29, '2025-09-01', '' ),
( '01K3QSJ5AYFV3RG646SVBM8A5G', 9, '2025-09-01', '' ),
( '01K3QST9HFNPVEGN1XFKHNY0PF', 47, '2024-09-01', '' ),
( '01K3R178Q5AQ2HZXQAHRPTDEG7', 47, '2025-10-01', '' ),
( '01K86HCSV6CCTEH47AY9MMVRAE', 11, '2025-10-23', '' ),
( '01K86P24YQSP4QHYEFM74BZFG8', 29, '2025-10-01', '' ),
( '01KFBZQR6B6H50BSZ0J43JDTP3', 53, '2023-06-27', '' ),
( '01KFC00VFH7CFNN3QRCD2Z2ZQ0', 53, '2023-06-27', '' ),
( '01KFC06P54N36D0854N3T6ZS3S', 53, '2026-01-20', '' ),
( '01KFC0JHK5S3R3RD5TJKMH10FN', 29, '2026-02-20', '' ),
( '01KFC0VGTDDD3SMR0F890W49EW', 29, '2026-02-20', '' ),
( '01KFC0ZQN9C9WE64HDYZQ5A59W', 29, '2026-02-20', '' ),
( '01KFC1CN134E5XF2MV67XXB6C2', 29, '2026-02-20', '' )
ON CONFLICT ( id_association_equipement ) DO NOTHING;



-- ML Chaudière ( partagée )
INSERT INTO equipement_association_actif ( fk_equipement, fk_actif, ts_date_debut, note ) VALUES 
( '01JXWWAZ8JCDA7JPDJB51AFK6G', 1, '2023-12-01', '' ),
( '01JXWWAZ8JCDA7JPDJB51AFK6G', 2, '2023-12-01', '' ),
( '01JXWWAZ8JCDA7JPDJB51AFK6G', 3, '2023-12-01', '' ),
( '01JXWWAZ8JCDA7JPDJB51AFK6G', 4, '2023-12-01', '' ),
( '01JXWWAZ8JCDA7JPDJB51AFK6G', 5, '2023-12-01', '' ),
( '01JXWWAZ8JCDA7JPDJB51AFK6G', 6, '2023-12-01', '' ),
( '01JXWWAZ8JCDA7JPDJB51AFK6G', 7, '2023-12-01', '' ),
( '01JY7065CSBNFXW1XYMGKCZ71S', 28, '2023-12-01', '' )
ON CONFLICT ( id_association_equipement ) DO NOTHING;


INSERT INTO equipement_association_actif ( fk_equipement, fk_actif, ts_date_debut, quantite, note ) VALUES 
( '01JY672CEQSBQ7P7XCYAEWQFNP', 37, '2023-12-01', 1, '' ),
( '01JY672CEQSBQ7P7XCYAEWQFNP', 31, '2023-12-01', 4, '' ),
( '01JY6YQBGH2QJF968WSX12YDPQ', 22, '2024-06-01', 1, '' ),
( '01JY6YQBGH2QJF968WSX12YDPQ', 23, '2024-06-01', 1, '' ),
( '01JY6YQBGH2QJF968WSX12YDPQ', 37, '2024-06-01', 2, 'en attente à St. Gaultier' ),
( '01JY700DR5RPNR8W73A1A5MZBE', 28, '2023-12-01', 4, '' )
ON CONFLICT ( id_association_equipement ) DO NOTHING;


INSERT INTO entretient_equipement ( ts_date_entretient, label, est_entretient_realise_par_professionnel, realise_par, statut, note, fk_equipement ) VALUES
( '2023-08-23', 'Maintenance ( détartrage ).', DEFAULT, DEFAULT, 'FAIT', '', '01JXX3P6ZFJJFPA36NYPZ8YWCX' );


INSERT INTO entretient_bien ( ts_date_entretient, label, est_entretient_realise_par_professionnel, realise_par, statut, note, fk_bien ) VALUES
( DEFAULT, 'Maintenance Couverture S6 ( application produit anti dépôt vets ).', DEFAULT, DEFAULT, 'A FAIRE', 'REF : Produit', '1' ),
( DEFAULT, 'Maintenance Volets ( protection anti corrosion ).', DEFAULT, DEFAULT, 'A FAIRE', 'REF : Produit = ?. + RAF : 10 volets', '1' ),
( DEFAULT, 'COMBLE ATELIER : Maintenance Couverture (renfort liteaux ).', DEFAULT, DEFAULT, 'EN COURS', 'RAF : 50%', '3' ),
( '2025-06-15', 'Nettoyage + Coup de blanc Entrée commun', DEFAULT, DEFAULT, DEFAULT, '', '2' );


INSERT INTO entretient_actif ( ts_date_entretient, label, est_entretient_realise_par_professionnel, realise_par, statut, note, fk_actif ) VALUES
( '2025-06-25', 'Maintenance départ location longue ( 3 ans ).', DEFAULT, DEFAULT, 'FAIT', 'Nettoyage en profondeur. Vernissage PT Cuisine. Reprise globalle SDB ( jointoyage, détartrage des aprois de douche, chagement des accessoires ( miroir, lampe, poubelle, brosse WC, ajout dévidoir papier toilette ) ).', '9' );