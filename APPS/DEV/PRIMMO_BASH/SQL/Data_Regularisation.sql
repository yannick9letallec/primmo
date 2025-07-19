--
--
--		REGULARISATION
--
--
insert into regularisation 
-- Denis Rognat
( fk_location, ts_date_regularisation, total_charges_provisionnees, montant_reel_demande, total_charges_reelles_individuelles, total_charges_reelles_globalles, est_soldee, note )
values 
( 19,'2025-03-03 09:00:00+10',503.30,350.00,906.20,3578.93,true, 'Régul passée de 402.90 à 350.00 soit 50 €, pour bonne conduite. [ OK ]' ),
-- Vincent Maridat
( 18,'2025-03-03 09:00:00+10',544.26,350.00,995.177,3845.90,true, 'Régul passée de 450.00 à 350.00 soit 100 €, pour bonne conduite & maniaquerie. [ OK ]' );




--
--
-- LIGNES REGULARISATION
--
--
insert into ligne_regularisation ( fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel, ts_date_arret, note ) 
-- Denis Rognat
VALUES 
( 1,1,DEFAULT,186.30,62.45,'2024-09-16 08:00:00+10', '' ),
( 1,2,DEFAULT,2332.20,542.30,'2025-02-04 09:00:00+10', '' ),
( 1,3,DEFAULT,1060.50,301.45,'2025-02-06 09:00:00+10', '' ),
-- Vincent Maridat
( 2,1,DEFAULT,220.00,73.70,'2024-09-16 08:00:00+10', '' ),
( 2,2,DEFAULT,2496.50,597.10,'2025-02-04 09:00:00+10', '' ),
( 2,3,DEFAULT,1129.25,324.40,'2025-02-06 09:00:00+10', '' );

