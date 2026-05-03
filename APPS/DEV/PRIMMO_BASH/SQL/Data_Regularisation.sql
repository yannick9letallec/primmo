--
--
--		REGULARISATION
--
--
INSERT INTO primmo_bash_dev.regularisation (id, fk_location, ts_date_regularisation, montant_reel_demande, total_charges_provisionnees, total_charges_reelles_individuelles, total_charges_reelles_globalles, est_finale, est_soldee, note, xtra_data, libre_1, libre_2, libre_3) VALUES
	(1, 20, '2025-03-03 00:00:00+01', 350.00, 503.30, 906.20, 3578.93, false, true, 'Régul passée de 402.90 à 350.00 soit 50 €, pour bonne conduite. [ OK ]', NULL, NULL, NULL, NULL),
	(2, 19, '2025-03-03 00:00:00+01', 350.00, 544.26, 995.18, 3845.90, false, true, 'Régul passée de 450.00 à 350.00 soit 100 €, pour bonne conduite & maniaquerie. [ OK ]', NULL, NULL, NULL, NULL),
	(3, 20, '2025-08-29 00:00:00+02', NULL, 211.48, 607.47, 2638.53, true, false, NULL, NULL, NULL, NULL, NULL),
	(4, 19, '2025-08-29 00:00:00+02', NULL, 295.90, 720.71, 2965.92, true, false, NULL, NULL, NULL, NULL, NULL),
	(5, 46, '2026-03-09 17:14:58.172937+01', NULL, 245.90, 522.39, 2313.25, true, false, NULL, NULL, NULL, NULL, NULL),
	(6, 28, '2026-04-22 12:27:40.381955+02', NULL, 337.70, 702.56, 2926.95, true, false, NULL, NULL, NULL, NULL, NULL) 
ON CONFLICT DO NOTHING;


--
--
-- LIGNES REGULARISATION
--
--
INSERT INTO primmo_bash_dev.ligne_regularisation (id, fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel, ts_date_arret, details, note, xtra_data, libre_1, libre_2, libre_3) VALUES
	(1, 1, 1, 1, 186.30, 62.45, '2024-09-16 00:00:00+02', NULL, '', NULL, NULL, NULL, NULL),
	(2, 1, 2, 1, 2332.20, 542.30, '2025-02-04 00:00:00+01', NULL, '', NULL, NULL, NULL, NULL),
	(3, 1, 3, 1, 1060.50, 301.45, '2025-02-06 00:00:00+01', NULL, '', NULL, NULL, NULL, NULL),
	(4, 2, 1, 1, 220.00, 73.70, '2024-09-16 00:00:00+02', NULL, '', NULL, NULL, NULL, NULL),
	(5, 2, 2, 1, 2496.50, 597.10, '2025-02-04 00:00:00+01', NULL, '', NULL, NULL, NULL, NULL),
	(6, 2, 3, 1, 1129.25, 324.40, '2025-02-06 00:00:00+01', NULL, '', NULL, NULL, NULL, NULL),
	(7, 3, 1, 2, 219.78, 57.32, '2025-07-11 00:00:00+02', '{"info_synthetisation": "Valeur Forfaitaire", "date_debut_synthetisation": "2025-04-01", "montant_forfaite_individuel_jour": 0.65}', NULL, NULL, NULL, NULL, NULL),
	(8, 3, 2, 1, 1213.41, 249.96, '2025-07-11 00:00:00+02', NULL, NULL, NULL, NULL, NULL, NULL),
	(9, 3, 3, 1, 488.08, 106.43, '2025-07-11 00:00:00+02', NULL, NULL, NULL, NULL, NULL, NULL),
	(10, 3, 8888, 1, 717.26, 193.76, '2025-07-11 00:00:00+02', NULL, NULL, NULL, NULL, NULL, NULL),
	(11, 4, 1, 2, 253.58, 67.56, '2025-09-01 00:00:00+02', '{"info_synthetisation": "Valeur Forfaitaire", "date_debut_synthetisation": "2025-04-01", "montant_forfaite_individuel_jour": 0.65}', NULL, NULL, NULL, NULL, NULL),
	(12, 4, 2, 3, 1278.55, 276.29, '2025-09-01 00:00:00+02', '{"info_synthetisation": "Valeur ( n-1 )", "date_debut_synthetisation": "2025-08-04", "montant_forfaite_individuel_jour": 0.74193549156189}', NULL, NULL, NULL, NULL, NULL),
	(13, 4, 3, 3, 590.07, 152.72, '2025-09-01 00:00:00+02', '{"info_synthetisation": "Valeur ( n-1 )", "date_debut_synthetisation": "2025-08-06", "montant_forfaite_individuel_jour": 1.56508195400238}', NULL, NULL, NULL, NULL, NULL),
	(14, 4, 8888, 1, 843.72, 224.14, '2025-09-01 00:00:00+02', NULL, NULL, NULL, NULL, NULL, NULL),
	(15, 5, 1, 2, 98.80, 98.80, '2026-02-06 00:00:00+01', '{"info_synthetisation": "Valeur Forfaitaire", "date_debut_synthetisation": "2025-09-08", "montant_forfaite_individuel_jour": 0.65}', NULL, NULL, NULL, NULL, NULL),
	(16, 5, 2, 1, 1637.19, 304.22, '2026-02-06 00:00:00+01', NULL, NULL, NULL, NULL, NULL, NULL),
	(17, 5, 3, 3, 368.49, 67.09, '2026-02-06 00:00:00+01', '{"info_synthetisation": "Valeur ( n-1 )", "date_debut_synthetisation": "2026-02-06", "montant_forfaite_individuel_jour": 0.646864414215088}', NULL, NULL, NULL, NULL, NULL),
	(18, 5, 8888, 3, 208.77, 52.28, '2026-02-06 00:00:00+01', '{"info_synthetisation": "Valeur ( n-1 )", "date_debut_synthetisation": "2026-01-01", "montant_forfaite_individuel_jour": 0.456621011098226}', NULL, NULL, NULL, NULL, NULL),
	(19, 6, 1, 2, 133.25, 133.25, '2026-03-08 00:00:00+01', '{"info_synthetisation": "Valeur Forfaitaire", "date_debut_synthetisation": "2025-08-16", "montant_forfaite_individuel_jour": 0.65}', NULL, NULL, NULL, NULL, NULL),
	(20, 6, 2, 1, 2036.41, 400.98, '2026-03-08 00:00:00+01', NULL, NULL, NULL, NULL, NULL, NULL),
	(21, 6, 3, 1, 496.74, 95.39, '2026-03-08 00:00:00+01', NULL, NULL, NULL, NULL, NULL, NULL),
	(22, 6, 8888, 3, 260.55, 72.94, '2026-03-08 00:00:00+01', '{"info_synthetisation": "Valeur ( n-1 )", "date_debut_synthetisation": "2026-01-01", "montant_forfaite_individuel_jour": 0.456621011098226}', NULL, NULL, NULL, NULL, NULL) 
ON CONFLICT DO NOTHING;

-- UPDATING SEQUENCES
SELECT pg_catalog.setval('primmo_bash_dev.regularisation_id_seq', 6, true);
SELECT pg_catalog.setval('primmo_bash_dev.ligne_regularisation_id_seq', 22, true);

