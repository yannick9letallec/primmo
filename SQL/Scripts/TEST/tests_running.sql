SET search_path TO 'test';

CREATE OR REPLACE PROCEDURE test.unit_test_charges_sont_cloturables(  )
SET search_path TO 'test'
as $$
 declare
   r colocataire%rowtype;
  est_cloturable boolean;
 begin
	raise notice 'unit_test_est_cloturables';
	
	truncate colocataire, charges cascade;
	INSERT INTO colocataire( id, prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES 
	( 1, 'Lorada', 'Pichon', 2, '[2023-12-12, 2024-02-24]', 340, 30, ''),
	( 2, 'Billy', 'Banc', 1, '[2023-12-11, 2024-03-31]', 450, 30, ''),
	( 3,  'Florentin', 'Hucault', 4, '[2024-02-03, 2024-06-06]', 340, 50, ''),
	( 4, 'Gaetan', 'Abessolo', 3, '[2024-02-03, 2024-08-26]', 330, 30, ''),
	( 5, 'Vincent', 'Marida', 2, '[2024-04-06,]'::daterange, 340, 50, ''),
	( 6, 'Denis', 'Rognat', 6, '[2024-05-01, 2024-11-15]', 300, 50, ''),
	( 7, 'Remi', 'Nallet', 4, '[2024-10-07,]'::daterange, 340, 50, ''),
	( 8, 'Brice', 'Rostal', 5, '[2024-10-26,]'::daterange, 280, 50, ''),
	( 9, 'Bernardo', 'Perrini', 3, '[2024-11-01,]'::daterange, 340, 50, ''); 

	-- EAU
  	INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 1, '2023-11-21', '[2022-10-04, 2023-08-22)', 98.30 ),
    ( 1, '2024-05-10', '[2023-08-22, 2024-04-30]', 100.72 );
   	-- eau DU 2023-11-21 au 2024-03-31
    -- GAZ
    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 2, '2023-12-15', '[2023-11-04, 2023-12-04)', 246.17 ),
    ( 2, '2024-01-15', '[2023-12-04, 2024-01-04)', 395.72 ),
    ( 2, '2024-02-15', '[2024-01-04, 2024-02-04)', 532.75 ),
    ( 2, '2024-03-15', '[2024-02-04, 2024-03-04)', 373.25 ),
    ( 2, '2024-04-15', '[2024-03-04, 2024-04-04)', 273.27 ),
    ( 2, '2024-05-15', '[2024-04-04, 2024-05-04)', 197.25 ),
    ( 2, '2024-06-15', '[2024-05-04, 2024-06-04)', 113.11 ),
    ( 2, '2024-07-15', '[2024-06-04, 2024-07-04)', 65.65 ),
    ( 2, '2024-08-15', '[2024-07-04, 2024-08-04)', 48.94 );
   -- ( 2, '2024-09-15', '[2024-08-04, 2024-09-04)', 46.00 );
   
 --   ( 2, '2024-10-15', '[2024-09-04, 2024-10-04)', 83.49 ),
 --  	( 2, '2024-11-15', '[2024-10-04, 2024-11-04)', 196.94 );
   -- gaz DU 2023-11-04 au 2024-05-04
    -- ELEC
    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 3, '2023-12-07', '[2023-10-07, 2023-12-06)', 75.03 ),
    ( 3, '2024-02-07', '[2023-12-06, 2024-02-06)', 124.08 ),
    ( 3, '2024-04-07', '[2024-02-06, 2024-04-06)', 188.48 ),
    ( 3, '2024-06-07', '[2024-04-06, 2024-06-06)', 167.86 ),
    ( 3, '2024-08-07', '[2024-06-06, 2024-08-06)', 199.29 );
   
    --( 3, '2024-10-07', '[2024-08-06, 2024-10-06)', 190.94 );
   -- elec DU 2023-10-07 au 2024-02-06
	
	for r in  
   		select * from colocataire
   	loop   	
	   	select charges_sont_cloturables( r.id ) into est_cloturable;
	   
		raise notice '% : % : CLOTURABLE -- %, %', r.id, est_cloturable, r.nom, r.prenom;
   	end loop;
   
  	ASSERT charges_sont_cloturables( 2 ) is true, 'KO - Billy Banc ( 2 ) cloturable. Toutes charges présentes.';
  	ASSERT charges_sont_cloturables( 3 ) is false, 'KO - Florentin Huchaud ( 3 ). Non cloturable ( manque facture eau.';
	--ASSERT test.charges_sont_cloturables( r.id ) is true, 'OK - Denis Rognat ( 2 ) .';
	
 end;
$$ LANGUAGE plpgsql SECURITY DEFINER;


CREATE OR REPLACE PROCEDURE test.unit_test_calcul_provisions_payees()
SET search_path TO 'test'
as $$
 declare
	v_state  text;
	v_msg    text ;
	v_detail text  ;
	v_hint   text ;
	v_context text;
    r colocataire%rowtype;
    est_cloturable boolean;
 begin
	raise notice 'unit_test_est_cloturables';
	
	truncate colocataire, regularisation cascade;
	INSERT INTO colocataire( id, prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES 
	( 1, 'Lorada', 'Pichon', 2, '[2023-12-12, 2024-02-24]', 340, 30, ''),
	( 5, 'Vincent', 'Marida', 2, '[2024-04-06,]'::daterange, 340, 50, ''); 

	-- 1 : cloturable / sans regularisation
	ASSERT calcul_provisions_payees( 1, 1 ) = 72.74::money, 'KO - Lorada Pichon ( 1 ). CAS 1'; 
	-- 2 : non cloturable / sans regularisation
	ASSERT calcul_provisions_payees( 5, 2, '2024-07-31' ) = 191.00::money, 'KO - Vincent Marida ( 5 ). Cas  2.';
	-- creation de la regularisation pour le meme locataire
	INSERT INTO regularisation ( fk_colocataire, ts_date_regularisation, total_charges_provisionnees, total_charges_reelles_individuelles, est_finale, est_forcee, note ) VALUES 
	( 5, '2024-07-31', 191.00, 99999999, false, false, '' );

	-- 3 : non cloturable / avec regularisation
	ASSERT calcul_provisions_payees( 5, 3, '2024-10-21' ) = 134.44::money, 'KO -Vincent Marida ( 5 ). Cas  3';  
	INSERT INTO regularisation ( fk_colocataire, ts_date_regularisation, total_charges_provisionnees, total_charges_reelles_individuelles, est_finale, est_forcee, note ) VALUES 
		( 5, '2024-10-21', 134.44, 99999999, false, false, '' );
	
	-- 4 : cloturable / avec regularisation
	update colocataire set periode_occupation = '[2024-04-06,2024-12-12]' where id = 5;
	ASSERT calcul_provisions_payees( 5, 4 ) = 87.72::money, 'KO -Vincent Marida ( 5 ). Cas  4'; 
/*
	exception when sqlstate  'P0004' then 
        GET STACKED diagnostics 
        	v_state   = RETURNED_SQLSTATE,
            v_msg     = MESSAGE_TEXT,
            v_detail  = PG_EXCEPTION_DETAIL,
            v_hint    = PG_EXCEPTION_HINT,
            v_context = PG_EXCEPTION_CONTEXT;
       
		raise notice ' % % % % % ', v_state, v_msg, v_detail, v_hint, v_context;
*/
end;
$$ LANGUAGE plpgsql SECURITY DEFINER;


CREATE OR REPLACE PROCEDURE test.unit_test_sont_periodes_fusionnables(  )
SET search_path TO 'test'
as $$
 declare
 begin
	raise notice 'unit_test_sont_periodes_fusionnables // recherche de continuité dans les factures ( garantie l''absence de gap entre 2 facture. MAIS, sans excluer la possibilité de recouvrement entre 2 factures )';
	
	-- EAU
	truncate charges cascade;
  	INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 1, '2023-11-21', '[2022-10-04, 2023-08-22)', 98.30 ),
    ( 1, '2024-05-10', '[2023-08-22, 2024-04-30]', 100.72 );
  	ASSERT sont_periodes_fusionnables( 1 )= true, 'KO - Les charges d''eau ( id 1 ) devraient être fusionnables';
	
	truncate charges cascade;
   	INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 1, '2023-11-21', '[2022-10-04, 2023-08-22)', 98.30 ),
    ( 1, '2024-05-10', '[2023-08-25, 2024-04-30]', 100.72 );
	ASSERT sont_periodes_fusionnables( 1 ) = false, 'KO - Les charges d''eau ( id 1 ) devraient être non fusionnables.';
	  
    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 2, '2023-12-15', '[2023-11-04, 2023-12-04)', 246.17 ),
    ( 2, '2024-01-15', '[2023-12-04, 2024-01-04)', 395.72 ),
    ( 2, '2024-02-15', '[2024-01-04, 2024-02-04)', 532.75 ),
    ( 2, '2024-03-15', '[2024-02-04, 2024-03-04)', 373.25 ),
    ( 2, '2024-04-15', '[2024-03-04, 2024-04-04)', 273.27 ),
    ( 2, '2024-05-15', '[2024-04-04, 2024-05-04)', 197.25 ),
    ( 2, '2024-06-15', '[2024-05-04, 2024-06-04)', 113.11 ),
    ( 2, '2024-07-15', '[2024-06-04, 2024-07-04)', 65.65 ),
    ( 2, '2024-08-15', '[2024-07-04, 2024-08-04)', 48.94 );
	ASSERT sont_periodes_fusionnables( 2 ) = true, 'KO - Les charges d''elec ( id 2 ) devraient être fusionnables.';
	

	update charges set periode = daterange( '2024-05-15'::date, upper( periode ) ) where date_emission = '2024-06-15';
	ASSERT sont_periodes_fusionnables( 2 ) = false, 'KO - Les charges d''elec ( id 2 ) devraient être non fusionnables.';
    	
	truncate charges cascade;
 end;
$$ LANGUAGE plpgsql SECURITY DEFINER;



CREATE OR REPLACE PROCEDURE test.unit_test_appel_de_charge()
SET search_path TO 'test'
as $$
 declare
    r colocataire%rowtype;
    est_cloturable boolean;
   est_cloture boolean;
 begin
	raise notice 'unit_test_appel_de_charge';

	truncate colocataire, charges, regularisation, ligne_regularisation  cascade;
   
	-- 0.0 : appel forcé
	raise notice 'CAS 0.0 - REGULARISATION FORCEE - cloturable';
	INSERT INTO colocataire( id, prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES 
	( 1, 'Lorada', 'Pichon', 2, '[2023-12-12, 2024-02-24]', 340, 30, ''),
	( 5, 'Vincent', 'Marida', 2, '[2024-04-06,]'::daterange, 340, 50, ''); 
	assert appel_de_charge( 1, true, 1200 ) = 1200.00::money, 'KO. Appel de charge forcé';

	-- 0.1 : appel forcé
	raise notice 'CAS 0.0 - REGULARISATION FORCEE - non cloturable';
	assert appel_de_charge( 5, true, 1200 ) = 1200.00::money, 'KO. Appel de charge forcé';

	truncate colocataire, regularisation, ligne_regularisation  cascade;
	-- 1.1 : cloturable / sans regularisation
	raise notice 'CAS 1.1 : Pas d''antécédant de regularisation et clôturable';

	INSERT INTO colocataire( id, prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES 
	( 1, 'Lorada', 'Pichon', 2, '[2023-12-12, 2024-02-24]', 340, 30, ''),
	( 2, 'Billy', 'Banc', 1, '[2023-12-11, 2024-03-31]', 450, 30, ''),
	( 3,  'Florentin', 'Hucault', 4, '[2024-02-03, 2024-06-06]', 340, 50, ''),
	( 4, 'Gaetan', 'Abessolo', 3, '[2024-02-03, 2024-08-26]', 330, 30, ''),
	( 5, 'Vincent', 'Marida', 2, '[2024-04-06,]'::daterange, 340, 50, ''),
	( 6, 'Denis', 'Rognat', 6, '[2024-05-01, 2024-11-15]', 300, 50, ''),
	( 7, 'Remi', 'Nallet', 4, '[2024-10-07,]'::daterange, 340, 50, ''),
	( 8, 'Brice', 'Rostal', 5, '[2024-10-26,]'::daterange, 280, 50, ''),
	( 9, 'Bernardo', 'Perrini', 3, '[2024-11-01,]'::daterange, 340, 50, ''); 

	INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 1, '2023-11-21', '[2022-10-04, 2023-08-22)', 98.30 ),
    ( 1, '2024-05-10', '[2023-08-22, 2024-04-30]', 100.72 );
       INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 2, '2023-12-15', '[2023-11-04, 2023-12-04)', 246.17 ),
    ( 2, '2024-01-15', '[2023-12-04, 2024-01-04)', 395.72 ),
    ( 2, '2024-02-15', '[2024-01-04, 2024-02-04)', 532.75 ),
    ( 2, '2024-03-15', '[2024-02-04, 2024-03-04)', 373.25 ),
    ( 2, '2024-04-15', '[2024-03-04, 2024-04-04)', 273.27 ),
    ( 2, '2024-05-15', '[2024-04-04, 2024-05-04)', 197.25 ),
    ( 2, '2024-06-15', '[2024-05-04, 2024-06-04)', 113.11 ),
    ( 2, '2024-07-15', '[2024-06-04, 2024-07-04)', 65.65 ),
    ( 2, '2024-08-15', '[2024-07-04, 2024-08-04)', 48.94 );
    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 3, '2023-12-07', '[2023-10-07, 2023-12-06)', 75.03 ),
    ( 3, '2024-02-07', '[2023-12-06, 2024-02-06)', 124.08 ),
    ( 3, '2024-04-07', '[2024-02-06, 2024-04-06)', 188.48 ),
    ( 3, '2024-06-07', '[2024-04-06, 2024-06-06)', 167.86 ),
    ( 3, '2024-08-07', '[2024-06-06, 2024-08-06)', 199.29 );
   
	ASSERT appel_de_charge ( 1 ) = 677.93::money, 'KO - Lorada Pichon ( 1 ). CAS 1.1'; 

	raise notice 'VERIFICATION DE LA MAJ DES COLONNES : est_cloturable, est_cloture';
	select est_charge_cloturable, est_charge_cloture into est_cloturable, est_cloture from TEST.COLOCATAIRE C where id = 1;
	ASSERT est_cloturable = true, 'KO - Lorada Pichon, devrait etre marquée ''est_cloturable''.';
	ASSERT est_cloture = true, 'KO - Lorada Pichon, devrait etre marquée ''est_cloture''.';


	
	-- 2.1 : non cloturable / regularisation
	raise notice 'CAS 2 : Pas d''antécédant de regularisation et non clôturable ... 1ère régularisation';

	ASSERT appel_de_charge ( 5 ) = ::money, 'KO - Lorada Pichon ( 1 ). CAS 1'; 
	
*/
	--truncate colocataire, charges, regularisation, ligne_regularisation  cascade;
end;
$$ LANGUAGE plpgsql SECURITY DEFINER;


CREATE OR REPLACE PROCEDURE test.run_tests()
SET search_path TO 'test'
as $$
 declare
 begin
	call test.unit_test_charges_sont_cloturables();
	call unit_test_calcul_provisions_payees();
	call unit_test_sont_periodes_fusionnables();

	-- appel de charge forcé 
	call unit_test_appel_de_charge();
  end
$$ LANGUAGE plpgsql SECURITY DEFINER;


call test.run_tests();



table test.regularisation ;
select test.lire_derniere_date_regul( 5 );

select test.calcul_provisions_payees( 5,2, '2024-07-31' );
select calcul_provisions_payees( 5, 3, '2024-10-21' );
select calcul_provisions_payees( 5, 4 );
select * from test.colocataire;
select * from test.charges;
   

-- CHARGES
    ( 2, '2024-06-15', '[2024-05-04, 2024-06-04)', 113.11 ),
    ( 2, '2024-07-15', '[2024-06-04, 2024-07-04)', 65.65 ),
    ( 2, '2024-08-15', '[2024-07-04, 2024-08-04)', 48.94 ),
    ( 2, '2024-09-15', '[2024-08-04, 2024-09-04)', 46.00 ),
    ( 2, '2024-10-15', '[2024-09-04, 2024-10-04)', 83.49 ),
   	( 2, '2024-11-15', '[2024-10-04, 2024-11-04)', 196.94 )
   	( 3, '2024-04-07', '[2024-02-06, 2024-04-06)', 188.48 ),
    ( 3, '2024-06-07', '[2024-04-06, 2024-06-06)', 167.86 ),
    ( 3, '2024-08-07', '[2024-06-06, 2024-08-06)', 199.29 ),
    ( 3, '2024-10-07', '[2024-08-06, 2024-10-06)', 190.94 )
   	
    
-- appel de charge initial
select appel_de_charge( 1000000);

INSERT INTO colocataire( id, prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
1000001, 'test_bail_fini_et_charges_cloturable', 'test_03_nom', 1002, '[2024-01-01,2024-02-25]'::daterange, 280, 50, 'test' ); 

-- appel de charge initial et cloturable
select appel_de_charge( 1000001 );

INSERT INTO charges ( fk_type_charge, date_emission, periode, montant, note ) VALUES 
    ( 1, '2024-05-31', '[2024-01-01,2024-04-30)',142.51, 'test' ),
    ( 2, '2024-02-15', '[2024-01-01,2024-01-31)',207.39, 'test' ),
    ( 2, '2024-03-15', '[2024-02-01,2024-02-28)',207.39, 'test' ),
    ( 2, '2024-04-15', '[2024-03-01,2024-03-31)',207.39, 'test' ),
    ( 3, '2024-04-07', '[2024-01-01,2024-03-31)',300.77, 'test' );


    ( 3, '2024-12-07', '[2024-10-06,2024-12-06)',142.51, 'test' );
--INSERT INTO regularisation ( fk_colocataire, ts_date_regularisation, periode_couverte, montant_regularisation, total_charges_provisionnees, total_charges_reelles, est_finale, note ) VALUES 
  ( 1000, '2024-03-31', '[2023-10-07, 2023-12-06]', 100.00, 30.00, 120.00, true, '' );


-- 2 > insertion de mock data pour permettre une cloture de charge
-- ces données de test permettent de tester une cloture de charge sur le locataire 6


DELETE from charges where note = 'test';
DELETE from colocataire where note = 'test';
DELETE from regularisation where note = 'test';

update colocataire set est_charge_cloturable = false;

INSERT INTO colocataire( prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
'test_bail_en_cours', 'test_01_nom', 1000, '[2024-01-01,]'::daterange, 340, 50, 'test' ); 
INSERT INTO colocataire( prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
'test_bail_fini_et_charges_non_cloturable', 'test_02_nom', 1001, '[2024-01-01,2024-12-31]'::daterange, 420, 50, 'test' ); 
INSERT INTO colocataire( prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
'test_bail_fini_et_charges_cloturable', 'test_03_nom', 1002, '[2024-01-01,2024-08-31]'::daterange, 280, 50, 'test' ); 
INSERT INTO colocataire( prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
'test_bail_fini_et_charges_non_cloturable_et_forcees', 'test_04_nom', 1003, '[2024-01-01,2099-08-31]'::daterange, 910, 95, 'test' ); 

-- INSERT INTO regularisation ( fk_colocataire, ts_date_regularisation, periode_couverte, montant_regularisation, total_charges_provisionnees, total_charges_reelles, est_finale, est_forcee, note ) VALUES 
  ( 1000, '2024-03-31', '[2023-10-07, 2023-12-06]', 100.00, 30.00, 120.00, true, true, 'test' );

select charges_sont_cloturables( 1000001 );

INSERT INTO charges ( fk_type_charge, date_emission, periode, montant, note ) VALUES 
    ( 1, '2024-12-31', '[2024-01-01,2024-11-30)',142.51, 'test' );
    ( 2, '2024-11-15', '[2024-10-04,2024-11-04)',207.39, 'test' ),
    ( 2, '2024-12-15', '[2024-11-04,2024-12-04)',300.77, 'test' ),
    ( 3, '2024-12-07', '[2024-10-06,2024-12-06)',142.51, 'test' );

    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant, est_fractionnable ) VALUES 
    ( 6, '2023-12-07', '[2023-10-07, 2023-10-07)', 100, false );

delete from regularisation where fk_colocataire = 6;

CREATE TABLE IF NOT EXISTS colocataire_test ( LIKE colocataire INCLUDING ALL );

-- should insert
INSERT INTO colocataire( prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
  'Lorada', 'Pichon', 2, '[2023-12-12, 2024-02-24]', 340, 30, ''); 

-- should generate exclusion on chambre / periode_occupation overlap
INSERT INTO colocataire( prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
  'Lorene', 'Dubois', 2, '[2024-02-24, 2024-02-24]', 350, 50, ''); 


-- should insert
INSERT INTO colocataire( prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
  'Billy', 'Banc', 1, '[2023-12-11, 2024-04-11]', 450, 30, ''); 

DROP TABLE IF EXISTS colocataire_test;

RESET search_path;