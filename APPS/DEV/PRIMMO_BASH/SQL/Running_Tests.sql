DROP schema IF exists primmo_bash_test CASCADE;
CREATE SCHEMA IF NOT EXISTS primmo_bash_test;


SET search_path TO primmo_bash_test,public;



DROP FUNCTION IF EXISTS unit_test_regularisation_est_cloturable;
CREATE OR REPLACE FUNCTION unit_test_regularisation_est_cloturable(  )
RETURNs SETOF text as $$
 declare
   con_existe int;
   r record;
   est_cloturable boolean;
 begin
	raise notice E'\n [ START ] : unit_test_est_cloturables';

	con_existe = ( SELECT con.oid::regclass
					FROM pg_catalog.pg_constraint con
					INNER JOIN pg_catalog.pg_namespace nsp ON con.connamespace = nsp.oid
					WHERE conname = 'location_fk_actif_periode_occupation_excl'
					AND nsp.nspname = 'primmo_bash_test' );
	
	-- on supprime la contrainte d'exclusion pour les besoins du test
	if con_existe is not null then
		return query select lives_ok( $delim$ ALTER TABLE location DROP CONSTRAINT location_fk_actif_periode_occupation_excl $delim$ );
	end if;


	-- ancien bail, terminé et toutes factures dispo
  	return query select ok( regularisation_est_cloturable( 21 ) is true, 'KO - Rostal, Brice ( 21 ) cloturable. Toutes charges présentes.' );

	-- on simle un bail en cours
	return query select lives_ok( $delim$ update primmo_bash_test.location set periode_occupation = daterange( lower( periode_occupation ), null) where id = 23 $delim$ );
  	return query select ok( regularisation_est_cloturable( 23 ) is false, 'KO - Lucy Beya( 3 ). Non cloturable ( manque facture eau.' );
	
	-- location avec une fin de bail à la date actuelle, pour simuler une période aveugle ( manque de facture ) > NON CLOTURABLE
	return query select lives_ok( $delim$ update location set periode_occupation = daterange( lower( periode_occupation ), current_date ) where id = 20 $delim$ );
	return query select ok( regularisation_est_cloturable( 20 ) is false, 'OK - Remi Nallet ( 20 ) .' );


	raise notice '[ END - OK ] : unit_test_est_cloturables';
 end;
$$
LANGUAGE plpgsql SET search_path TO primmo_bash_test,public SECURITY DEFINER;


DROP function IF EXISTS unit_test_calcul_provisions_payees;
CREATE OR REPLACE FUNCTION unit_test_calcul_provisions_payees()
RETURNS SETOF text as $$
 declare
    --r locataire%rowtype;
    est_cloturable boolean;
 begin
	raise notice E'\n[ START ] : unit_test_calcul_provisions_payees';
	

	raise notice 'CAS 1 : cloturable / sans regularisation';
	return query select ok( calcul_provisions_payees( 17 ) = 203.61, 'OK - Gaetan Abessolo ( id personas : 17 ). CAS 1.' );
	
	raise notice 'CAS 2 : non cloturable / sans regularisation ( update required to keep test data bullet proof from dev schema imports )';

	return query select lives_ok( $delim$ update location set periode_occupation = daterange( lower( periode_occupation ), null ) where id = 1 $delim$ );
	return query select ok( calcul_provisions_payees( 1, '2025-07-08'::date ) = 40.66, 'OK - Celena Silvera ( id personas :1 ). CAS 2' ); 
	--
	raise notice 'CAS 3 : non cloturable / avec regularisation';
	return query select lives_ok( $delim$ update location set periode_occupation = daterange( lower( periode_occupation ), null ) where id = 19 $delim$ );
	return query select ok( calcul_provisions_payees( 19, '2025-07-08'::date ) = 206.56, 'OK - Denis Rognat ( id personas :19 ). Cas  3' );  
	--
	raise notice 'CAS 4 : cloturable / avec regularisation / ( date d''appel largement ultérieure à la date de fin de bail ). En cas de fin de bail et de régul, les provisions sont toujours les même ( [ date derniere regul, date fin bail ]. Peut importe la date d''appel';
	return query select lives_ok( $delim$ update location set periode_occupation = daterange( '2024-04-06', '2025-06-07' ) where id = 18 $delim$ );
	return query select ok(  calcul_provisions_payees( 18 ) = 154.92, 'KO - Vincent Marida ( 18 ). Cas  4' ); 
	
	raise notice '[ END - OK ] : unit_test_calcul_provisions_payees';
end;
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_test,public SECURITY DEFINER;


DROP FUNCTION IF EXISTS primmo_bash_test.unit_test_charges_sont_periodes_adjacentes;
CREATE OR REPLACE FUNCTION primmo_bash_test.unit_test_charges_sont_periodes_adjacentes()
RETURNS SETOF text as $$
 begin
	--
	-- PG TAP / 1st time in house !
	--
	-- select plan( 1 );
	--raise notice 'unit_test_sont_periodes_fusionnables // recherche de continuité dans les factures ( garantie l''absence de gap entre 2 facture. MAIS, sans excluer la possibilité de recouvrement entre 2 factures )'; 

	-- 1er tests qd tout est ok	
	-- EAU
  	return query select ok( charges_sont_periodes_fusionnables( 1 ) = true, 'Les charges d''eau ( id 1 ) sont fusionnables' );
	-- GAZ
	return query select ok(  charges_sont_periodes_fusionnables( 2 ) = true, 'Les charges de GAZ ( id 2 ) sont fusionnables.' );
   	
	

	-- insert should NOT fail ( as update )
	return query select lives_ok( $aze$ INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 9999, '2023-11-21', DEFAULT, 234.85 )  $aze$, 'OK : INSERT type charge 9999 with periode = default value.' );	

	return query select lives_ok( $aze$ INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 7777, '2023-11-21', DEFAULT, 139.25 ) $aze$, 'OK : INSERT type charge 7777 with periode = default value.' );	
	

	-- insert should fail ( as update )
	return query select throws_ok( $aze$ INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    		( 1, '2023-11-21', '[2025-04-05, 2025-08-22)', 234.85 ) $aze$, 'P0001', NULL, 'OK 1 : Exception catchée si on INSERT une charge avec une periode non adjacente.' );	
	
	return query select throws_ok( $aze$ INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 9999, '2023-11-21', '[2025-04-05,)', 234.85 ) $aze$, '23514', NULL, 'OK 2 : Exception catchée si on INSERT une charge avec une periode non adjacente.' );	  


	-- select finish( );
 end;
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_test,public SECURITY DEFINER;


DROP FUNCTION IF EXISTS unit_test_regularisation_est_pertinente;
CREATE OR REPLACE FUNCTION primmo_bash_test.unit_test_regularisation_est_pertinente ()
RETURNS SETOF text as $$
 declare
	/*
    r locataire%rowtype;
    est_cloturable boolean;
    est_cloture boolean;
	*/
    v_query text;
    v_union_parts text[];
    v_schema_record record;
    v_error_msg text;
	nb_line int;
	d date;
 begin
	raise notice 'unit_test_appel_de_charge';


	nb_line = ( select count(*) from charges );
	raise notice 'nb lines : %', nb_line;
	return query SELECT lives_ok( $aze$ delete from charges $aze$, 'PREPA - suppression des charges existantes'  );
	nb_line = ( select count(*) from charges );
	raise notice 'nb lines : %', nb_line;


	-- SANS REGUL ( locataire id : 22 / Bernardo Parrini )
	raise notice 'CAS_0.0 - bail qui démarre ( date du jour ). Aucune nouvelle sans facture..... NON pertinent ( location id : 22 ( Bernardo Parrini )';
	return query SELECT lives_ok( $aze$ UPDATE location SET periode_occupation = daterange( ( current_date - interval '5 days' )::date, NULL ) WHERE id = 22 $aze$, 'PREPA - mise à jour du bail locataire id 22 : ' || current_date || ', null )' );
	return query SELECT ok( regularisation_est_pertinente( 22 ) = false, 'TEST_0.0. Régularisation non pertinente. Bail récent, et pas de nouvelle charge. Sans regul..' );
	
	raise notice 'CAS_0.1 - bail démarrÉ ( sans régul / sans nouvelle facture ).... NON Pertinent ( location id : : 22 ( Bernardo Parrini )';
	return query SELECT lives_ok( $aze$ UPDATE location SET periode_occupation = daterange( ( current_date - interval '8 months' )::date, NULL ) WHERE id = 22 $aze$, 'PREPA - mise à jour du bail locataire id 22 : ' || current_date || ' - 1 an, null )'  );
	return query SELECT ok( regularisation_est_pertinente( 22 ) = false, 'TEST_0.1. Régularisation non pertinente. Bail récent, et pas de nouvelle charge. Sans regul..' );	
	
    return query SELECT lives_ok( $aze$ INSERT INTO charges ( fk_type_charge, fk_bien, date_emission, periode, montant ) VALUES 
		( 1, 1, current_date - interval '6 month', daterange( ( current_date - interval '4 month' )::date, ( current_date - interval '1 month' )::date, '[)' ), 100.72 ) $aze$, 
		'PREPA - insertion d''une charge.' );

	raise notice 'CAS_0.2 - bail démarrÉ ( sans régul / avec 1 nouvelle facture ).... Pertinent ( location id : ';
	return query SELECT ok( regularisation_est_pertinente( 22 ) = true, 'TEST_0.2. Régularisation pertinente. Bail récent, et nouvelle charge. Sans regul..' );

	return query SELECT lives_ok( $aze$ delete from charges $aze$, 'PREPA - suppression des charges existantes'  );

	raise notice 'CAS_0.3 - bail terminé ( sans régul / sans nouvelle facture ).... Pertinent ( location id : ';
	return query SELECT lives_ok( $aze$ UPDATE location SET periode_occupation = daterange( ( current_date - interval '8 months' )::date, current_date ) WHERE id = 22 $aze$, 'PREPA - mise à jour du bail locataire id 22 : ' || current_date || ' - 1 an, null )'  );
	return query SELECT ok( regularisation_est_pertinente( 22 ) = false, 'TEST_0.3. Régularisation pertinente. Bail récent, et nouvelle charge. Sans regul..' );

    return query SELECT lives_ok( $aze$ INSERT INTO charges ( fk_type_charge, fk_bien, date_emission, periode, montant ) VALUES 
		( 1, 1, current_date - interval '6 month', daterange( ( current_date - interval '4 month' )::date, ( current_date - interval '1 month' )::date, '[)' ), 100.72 ) $aze$, 
		'PREPA - insertion d''une charge.' );

	raise notice 'TODO : CAS_0.4 - bail terminé ( sans régul / avec 1 nouvelle facture ).... Pertinent ( location id : ';
	return query SELECT ok( regularisation_est_pertinente( 19 ) = true, 'TEST_0.4. Régularisation pertinente. Bail récent, et nouvelle charge. Sans regul..' );
	-- on vide les charges ...


/*
	-- AVEC REGUL
	raise notice 'CAS _ - bail démarrÉ ( avec régul / sans nouvelle facture ).... NON Pertinent ( location id : 19 ( Denis Rognat )';
	return query SELECT lives_ok( $aze$ UPDATE location SET periode_occupation = daterange( '2024-04-06'::date, NULL ) WHERE id = 19 $aze$, 'PREPA - mise à jour du bail locataire id 19 : ' || current_date || ' - 1 an, null )'  );
	return query SELECT ok( regularisation_est_pertinente( 19 ) = false, 'OK. Régularisation non pertinente. Bail récent, et nouvelle charge. Sans regul..' );
*/
/*
	-- CLOTURE

	raise notice 'CAS _ - bail démarrÉ ( avec régul / avec nouvelle facture ).... Pertinent ( location id : ';
	
	raise notice 'CAS _ - bail terminé ( sans régul / sans nouvelle facture ).... NON Pertinent ( location id : ';
	raise notice 'CAS _ - bail terminé ( sans régul / avec nouvelle facture ).... Pertinent ( location id : ';
	raise notice 'CAS _ - bail terminé ( avec régul / sans nouvelle facture ).... NON Pertinent ( location id : ';
	raise notice 'CAS _ - bail terminé ( avec régul / avec nouvelle facture ).... Pertinent ( location id : ';
	
	raise notice 'CAS _ - bail terminé ( avec régul / avec nouvelle facture ).... Pertinent ( location id : ';
	
	-- pour tester la capacit de l'algo à remonter dans l'historique
	raise notice 'CAS _ - bail en cours ( avec régul partielle / avec nouvelle facture ).... Pertinent ( location id : ';
	raise notice 'CAS _ - bail terminé ( avec régul partielle / avec nouvelle facture ).... Pertinent ( location id : ';
	
	*/

/*
	raise notice 'CAS 1 - bail terminé. pas de régularisation mais factures ... Pertinence OK';
	INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 1, '2023-11-21', '[2022-10-04, 2023-08-22)', 98.30 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 1, '2024-05-10', '[2023-08-22, 2024-04-30]', 100.72 );
   
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 2, '2023-12-15', '[2023-11-04, 2023-12-04)', 246.17 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-01-15', '[2023-12-04, 2024-01-04)', 395.72 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-02-15', '[2024-01-04, 2024-02-04)', 532.75 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-03-15', '[2024-02-04, 2024-03-04)', 373.25 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-04-15', '[2024-03-04, 2024-04-04)', 273.27 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-05-15', '[2024-04-04, 2024-05-04)', 197.25 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-06-15', '[2024-05-04, 2024-06-04)', 113.11 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-07-15', '[2024-06-04, 2024-07-04)', 65.65 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-08-15', '[2024-07-04, 2024-08-04)', 48.94 );
   
    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 3, '2023-12-07', '[2023-10-07, 2023-12-06)', 75.03 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 3, '2024-02-07', '[2023-12-06, 2024-02-06)', 124.08 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 3, '2024-04-07', '[2024-02-06, 2024-04-06)', 188.48 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 3, '2024-06-07', '[2024-04-06, 2024-06-06)', 167.86 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 3, '2024-08-07', '[2024-06-06, 2024-08-06)', 199.29 );
   assert regularisation_est_pertinente( 1 ) = true, 'KO. La régularisation devrait être considérée comme pertinente. Absence de régularisation, mais présence de charges.';
  
  
 	raise notice 'CAS 2 - bail en cours. pas de régularisation, pas de factures ... Pertinence KO';
 	truncate table TEST.CHARGES cascade;
    assert regularisation_est_pertinente( 9 ) = false, 'KO. La régularisation devrait être considérée comme non pertinente. Absence de régularisation, et absence de charges.';

       INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 2, '2023-12-15', '[2023-11-04, 2023-12-04)', 246.17 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-01-15', '[2023-12-04, 2024-01-04)', 395.72 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-02-15', '[2024-01-04, 2024-02-04)', 532.75 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-03-15', '[2024-02-04, 2024-03-04)', 373.25 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-04-15', '[2024-03-04, 2024-04-04)', 273.27 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-05-15', '[2024-04-04, 2024-05-04)', 197.25 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-06-15', '[2024-05-04, 2024-06-04)', 113.11 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-07-15', '[2024-06-04, 2024-07-04)', 65.65 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-08-15', '[2024-07-04, 2024-08-04)', 48.94 );
   
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 3, '2023-12-07', '[2023-10-07, 2023-12-06)', 75.03 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 3, '2024-02-07', '[2023-12-06, 2024-02-06)', 124.08 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 3, '2024-04-07', '[2024-02-06, 2024-04-06)', 188.48 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 3, '2024-06-07', '[2024-04-06, 2024-06-06)', 167.86 );
   INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 3, '2024-08-07', '[2024-06-06, 2024-08-06)', 199.29 );
   
   	raise notice 'CAS 3 - bail en cours. pas de régularisation, mais présence factures hosr période de bail du locataire ... Pertinence KO';
   	assert regularisation_est_pertinente( 9 ) = false, 'KO. La régularisation devrait être considérée comme non pertinente. Absence de régularisation, présences de charges, non couvrantes.';

   
	raise notice 'CAS 4 - bail en cours. pas de régularisation, mais présence d''une factures couvrante et justifiant un appel de charge ... Pertinence OK';
    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
	( 3, '2024-11-01', '[2024-08-06, 2024-11-10)', 111.11 );
   	assert regularisation_est_pertinente( 9 ) = true, 'KO. La régularisation devrait être considérée comme pertinente. Absence de régularisation, présence d''une charge couvrante.';

   
	raise notice 'CAS 5 - bail en cours. Régularisation, absence de factures couvrantes ... Pertinence KO';
	delete from charges where MONTANT = 111.11::money;
	INSERT INTO regularisation ( id, fk_locataire, ts_date_regularisation, total_charges_provisionnees, total_charges_reelles_individuelles, est_finale, est_forcee, note ) VALUES 
	( 1000, 5, '2024-07-01', 191.00, 99999999.99, false, false, '' );
	assert regularisation_est_pertinente( 9 ) = false, 'KO. La régularisation devrait être considérée comme non pertinente. Régularisation, absence de charge couvrante.';


	raise notice 'CAS 6 - bail en cours. Régularisation, présence de factures couvrantes ... Pertinence OK';
    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
	    ( 3, '2024-12-01', '[2024-08-06, 2024-12-31)', 222.22 );
	  
	assert regularisation_est_pertinente( 9 ) = true, 'KO. La régularisation devrait être considérée  pertinente. Régularisation, présence de charge couvrante.';


	raise notice 'CAS 6.0 - bail en cours. 2 Régularisation, absence de factures couvrantes ... Pertinence KO';
	INSERT INTO regularisation ( id, fk_locataire, ts_date_regularisation, total_charges_provisionnees, total_charges_reelles_individuelles, est_finale, est_forcee, note ) VALUES 
	( 1001, 5, '2024-07-01', 191.00, 99999999.99, false, false, '' ); 
	assert regularisation_est_pertinente( 5 ) = false, 'KO. La régularisation devrait être considérée comme non pertinente. Régularisation, absence de charge couvrante.';


	-- CLOTURABILITE
	raise notice 'CAS 7 - bail terminé. Régularisation, absence de factures couvrantes ... Pertinence KO';
	INSERT INTO regularisation ( id, fk_locataire, ts_date_regularisation, total_charges_provisionnees, total_charges_reelles_individuelles, est_finale, est_forcee, note ) VALUES 
	( 2000, 4, '2024-07-01', 191.00, 99999999.99, false, false, '' );
	delete from charges where montant = 222.22::money;
	assert regularisation_est_pertinente( 4 ) = false, 'KO. La régularisation devrait être considérée non pertinente. Régularisation, et absence de charge couvrante.';


	-- cas de la cloturabilité des charges d'un bail.... Présence de tous les types de factures requis ?
	raise notice 'CAS 8 - bail terminé. Régularisation, présence d''une seule facture couvrante ... Pertinence KO';
	INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
	    ( 3, '2024-12-01', '[2024-08-06, 2024-12-31)', 333.33 );
	   	
	-- FORCAGES ... Forcément une regularisation. reprise. cloture 
	adssert regularisation_est_pertinente( 4 ) = false, 'KO. La régularisation devrait être considérée non pertinente. Régularisation, présence d''une charge couvrante ( non complétude des charges obligatoires ).';

	*/

        EXCEPTION WHEN OTHERS THEN
            -- Log but continue
            RAISE NOTICE 'Error processing %.%: %', 
                v_schema_record.system_name, 
                v_schema_record.table_name,
                SQLERRM;
        END;

$$ LANGUAGE plpgsql SET search_path TO primmo_bash_test,public SECURITY DEFINER;


DROP FUNCTION IF EXISTS unit_test_charges_verifier_factures_sont_saisies;
CREATE OR REPLACE FUNCTION unit_test_charges_verifier_factures_sont_saisies()
RETURNS SETOF text as $$
 declare
 BEGIN
	/*
	 * TEST CASES	
	 * 	RAISE ERROR : sur id bien ( sans charges configurables )
	 * FALSE : si 1 facture manque, entre la mise en service du bien et un delta tenant compte de la periodicité facture et d'un delai de saisiela date du jour 
	*/
	return query SELECT lives_ok( $aze$ INSERT INTO type_charge ( id, label, note ) VALUES ( 1111, 'charge fictive test', 'utilisé pour les test' ) $aze$, 'PREPA - ajout d''un type charge spécifique test.' );

	return query SELECT ok( primmo_bash_test.charges_verifier_factures_sont_saisies( 1, '2025-07-15' ) = true, '0.0 - toutes les factures sont saisies' );


	return query SELECT lives_ok( $aze$ UPDATE charges SET fk_type_charge = 1111 WHERE id = 32 $aze$, 'PREPA - on supprime la derniere facture d''eau. Création retard saisie  )'  );
	return query SELECT ok( charges_verifier_factures_sont_saisies( 1, '2025-07-15' ) = false, '0.1 - reatrd dans la saisie des factures' );
	return query SELECT lives_ok( $aze$ UPDATE charges SET fk_type_charge = 3 WHERE id = 32 $aze$, 'PREPA - on restaure la derniere facture d''eau. Retard dans la saisie  )'  );

	return query SELECT lives_ok( $aze$ UPDATE charges SET fk_type_charge = 1111 WHERE id = 27 $aze$, 'PREPA - on supprime une facture intermédiaire. Création ''trou'' dans la saisie  )'  );
	return query SELECT ok( charges_verifier_factures_sont_saisies( 1, '2025-07-15' ) = false, '0.2 -présence d''un gap dans la saisie des factures' );

	return query SELECT lives_ok( $aze$ UPDATE charges SET fk_type_charge = 3 WHERE id = 27 $aze$, 'PREPA - on restaure la facture à l''origine du gap.' );
	return query SELECT lives_ok( $aze$ UPDATE charges SET fk_type_charge = 1111 WHERE fk_type_charge = 2 $aze$, 'PREPA - suppression de toutes les factures electricité ( type_charge = 2 ).' );
	return query SELECT ok( charges_verifier_factures_sont_saisies( 1, '2025-07-15' ) = false, '0.3 - type de charge absent' );

	return query SELECT lives_ok( $aze$ delete from charges $aze$, 'PREPA - suppression de toutes les factures.' );
	return query SELECT throws_ok( $aze$ perform charges_verifier_factures_sont_saisies( 1, '2025-07-15' ) $aze$, null, '0.4 - exception / aucune facture disponible' );

 END;
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_test,public SECURITY DEFINER;


DROP FUNCTION IF EXISTS unit_test_regularisation_date_ideale_cloture;
CREATE OR REPLACE FUNCTION primmo_bash_test.unit_test_regularisation_date_ideale_cloture ()
RETURNS SETOF text as $$
 declare
 BEGIN
	-- le code erreur P0001 ne fonctionne pas ... on laisse à null
	return query SELECT throws_ok( $aze$ perform regularisation_date_ideale_cloture( 23 ) $aze$, null, '0.0 - Loc id 23 - Bail en cours. Cloture impossible > ERROR' );

	return query SELECT lives_ok( $aze$ UPDATE location SET periode_occupation = daterange( lower( periode_occupation ), current_date ) where id = 23 $aze$, 'PREPA - on génère une fin de bail pour la loc id 2311.' );
	return query SELECT ok( regularisation_date_ideale_cloture( 23 ) is not null, '1.0 - Loc id 23 - Bail Terminé. Cloture possible. La fonction retourne une valeur.' );	
	return query SELECT isa_ok( regularisation_date_ideale_cloture( 23 ), 'date', '1.1 - Loc id 23 - Bail Terminé. Cloture possible. La fonction retourne un type date' );

	-- TEST LIVE D. Rognat ( date fin de bail ancienne, regul cloture 100% naturelle
	return query SELECT lives_ok( $aze$ UPDATE location SET periode_occupation = daterange( lower( periode_occupation ), '2025-02-02' ) where id = 19 $aze$, 'PREPA - LOC ID : 19 - on génère une date fin de bail incluse dans toutes les charges recuperables.' );
	return query SELECT ok( regularisation_date_ideale_cloture( 19 ) = '2025-05-01', '2.0 - Loc id 19 - Bail Terminé. Cloture possible. La fonction retourne une date fixe & déterminable, basée sur les factures connues.' );		

	return query SELECT lives_ok( $aze$ UPDATE location SET periode_occupation = daterange( lower( periode_occupation ), current_date ) where id = 19 $aze$, 'PREPA - LOC ID : 19 - on génère une date fin de bail increcente, imposant une cloture synthetique.' );
	return query SELECT ok( regularisation_date_ideale_cloture( 19 ) > current_date AND regularisation_date_ideale_cloture( 19 ) < ( current_date + interval '6 month' ), '2.1 - Loc id 19 - Bail Terminé. Cloture possible. La fonction retourne une date comprise entre la date courante et les 6 prochains mois...' );
/*
			TEST CASES
			les cas de sortie :
				fin de bail null 

			cas nominaux :
				- toutes charges à synthetiser ( renvoi la date courante )
				- seule une charge est naturelle

	return query select * from finish();
		*/
 END;
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_test,public SECURITY DEFINER;

\q
-- 1st steps to pg testing ( well before pg tap ). Adding, and leveling up pg_tap make the following obsolete. 
/* -- the equivalence of this function is used by pg_prove ... ( as it works kinda the same way )
 * 
DROP PROCEDURE IF EXISTS run_tests;
CREATE OR REPLACE PROCEDURE run_tests()
as $$
 BEGIN
	select primmo_bash_test.unit_test_regularisation_est_cloturable();
	call unit_test_calcul_provisions_payees();
	call unit_test_charges_sont_periodes_adjacentes();
	 /*
	call unit_test_regularisation_est_pertinente();
	-- appel de charge forcé 
	call unit_test_appel_de_charge(); 
	*/
END 
$$ 
LANGUAGE plpgsql SET search_path TO primmo_bash_test SECURITY DEFINER;
*/
\q

SELECT CURRENT_SCHEMA;
call primmo_bash_test.run_tests();
SELECT primmo_bash_test.calcul_provisions_payees( 18 );
call primmo_bash_test.unit_test_calcul_provisions_payees();



/*
 * *************************** *
 * *************************** *
 * *************************** *
 * *************************** *
 * *************************** *  
 */




call primmo_bash_dev.unit_test_regularisation_est_pertinente();
table TEST.COLOCATAIRE ;
table TEST.CHARGES  ;
table TEST.ligne_regularisation  ;
select primmo_bash_dev.appel_de_charge ( 5 );


CREATE OR REPLACE PROCEDURE unit_test_appel_de_charge(
as $$
 DECLARE
 	v_state  text;
	v_msg    text;
	v_detail text;
	v_hint   text;
	v_context text;

    r locataire%rowtype;
    est_cloturable boolean;
    est_cloture boolean;
  	low date;
 begin
	raise notice 'unit_test_appel_de_charge';

	truncate locataire, charges, regularisation, ligne_regularisation  cascade;
    ---------------
	-------------------------------------- FORCAGE DES CHARGES / Montant fixe ( TODO Charge Forcée depuis moyenne )
	---------------
	
	-- 0.0 : appel forcé
	raise notice 'CAS 0.0 - REGULARISATION FORCEE - cloturable';
	INSERT INTO locataire( id, prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES 
	( 1, 'Lorada', 'Pichon', 2, '[2023-12-12, 2024-02-24]', 340, 30, ''),
	( 5, 'Vincent', 'Marida', 2, '[2024-04-06,]'::daterange, 340, 50, ''); 
	assert appel_de_charge( 1, true, 1200 ) = 1200.00::money, 'KO. Appel de charge forcé';

	-- 0.1 : appel forcé
	raise notice 'CAS 0.0 - REGULARISATION FORCEE - non cloturable';
	assert appel_de_charge( 5, true, 1200 ) = 1200.00::money, 'KO. Appel de charge forcé';

	truncate locataire, regularisation, ligne_regularisation  cascade;
    ---------------
	-------------------------------------- CHARGES CLASSIQUES ET DIRECTES ( sans régularisations ) / Montant fixe ( TODO Charge Forcée depuis moyenne )
	---------------
	-- 1.1 : cloturable / sans regularisation
	raise notice 'CAS 1.1 : Pas d''antécédant de regularisation et clôturable';

	INSERT INTO locataire( id, prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES 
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
    ( 1, '2024-05-10', '[2023-08-22, 2024-04-30)', 100.72 );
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
   
	ASSERT appel_de_charge ( 1 ) = (490.23)::money, 'KO - Lorada Pichon ( 1 ). CAS 1.1'; 

	raise notice 'VERIFICATION DE LA MAJ DES COLONNES : est_cloturable, est_cloture';
	select est_charge_cloturable, est_charge_cloture into est_cloturable, est_cloture from TEST.COLOCATAIRE C where id = 1;
	ASSERT est_cloturable = true, 'KO - Lorada Pichon, devrait etre marquée ''est_cloturable''.';
	ASSERT est_cloture = true, 'KO - Lorada Pichon, devrait etre marquée ''est_cloture''.';


	-- 2.1 : non cloturable / regularisation
	raise notice 'CAS 2.0 : Pas d''antécédant de regularisation et non clôturable ... 1ère régularisation';
	ASSERT appel_de_charge ( 5 ) = (-156.54)::money, 'KO - Vincent Marida ( 5 ). CAS 2.0'; 


	raise notice 'CAS 2.1 : Regularisation existante ( facture eau absente de la précédente, qu''on ajoute pour le test ) ), non clôturable ... 2nde régularisation';
	INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 1, '2024-11-01', '[2024-04-30, 2024-09-30)', 411.57 );
	ASSERT appel_de_charge ( 5 ) = (142.44)::money, 'KO - Vincent Marida ( 5 ). CAS 2.1'; 
	
	raise notice 'CAS 2.2 : Regularisation existante ( facture eau absente de la précédente, qu''on ajoute pour le test ) ), non clôturable ... 2nde régularisation';
	INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 2, '2024-10-15', '[2024-08-04,2024-10-04)', 1225.87 ),
	( 3, '2024-10-07', '[2024-08-06,2024-10-04)', 1993.29 );
	ASSERT appel_de_charge ( 5 ) = (1377.77)::money, 'KO - Vincent Marida ( 5 ). CAS 2.2'; 
	--truncate locataire, charges, regularisation, ligne_regularisation  cascade;


	select lower( periode_occupation ) INTO low FROM locataire WHERE id = 2;
	update locataire SET periode_occupation = daterange( low, '2024-12-31' ) where id = 2;
	INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 1, '2024-10-15', '[2024-09-30,2025-01-31)', 100.05 ),
	( 2, '2024-12-30', '[2024-10-04, 2025-01-31)', 367.21 ),
	( 3, '2024-10-07', '[2024-10-04,2025-01-31)', 609.34 );
	ASSERT appel_de_charge ( 5 ) = (1000)::money, 'KO - Vincent Marida ( 5 ). CAS 2.3'; 

	exception when others then 

        GET STACKED diagnostics 
        	v_state   = RETURNED_SQLSTATE,
            v_msg     = MESSAGE_TEXT,
            v_detail  = PG_EXCEPTION_DETAIL,
            v_hint    = PG_EXCEPTION_HINT,
            v_context = PG_EXCEPTION_CONTEXT;
       
		raise notice ' % % % % % ', v_state, v_msg, v_detail, v_hint, v_context;
		raise notice '[KO] : ERROR';
end;
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_test SECURITY INVOKER;










--
--
--
--
--
--






call unit_test_calcul_provisions_payees();




select primmo_bash_dev.regularisation_obtenir_derniere_date( 5 );

select primmo_bash_dev.calcul_provisions_payees( 5,2, '2024-07-31' );
select calcul_provisions_payees( 5, 3, '2024-10-21' );
select calcul_provisions_payees( 5, 4 );


table primmo_bash_dev.regularisation ;
table primmo_bash_dev.ligne_regularisation ;
select * from primmo_bash_dev.locataire;
select * from primmo_bash_dev.charges;
   

   	

INSERT INTO locataire( id, prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
1000001, 'test_bail_fini_et_charges_cloturable', 'test_03_nom', 1002, '[2024-01-01,2024-02-25]'::daterange, 280, 50, 'test' ); 



DELETE from charges where note = 'test';
DELETE from locataire where note = 'test';
DELETE from regularisation where note = 'test';

update locataire set est_charge_cloturable = false;


table primmo_bash_dev.regularisation ;
table primmo_bash_dev.ligne_regularisation ;
SELECT ts_date_arret FROM ligne_regularisation AS lr 
WHERE fk_regularisation = (
	SELECT max( id ) FROM regularisation WHERE fk_locataire = 5
);

SELECT COALESCE( "SELECT max( id ) FROM regularisation WHERE fk_locataire = 5", 12 );

INNER JOIN regularisation AS r ON lr.fk_regularisation = r.id
INNER JOIN locataire AS c ON r.fk_locataire = c.id
GROUP BY fk_regularisation, ts_date_arret, fk_type_charge, c.id
having lr.fk_type_charge = 1 AND c.id = 5;

-- INSERT INTO regularisation ( fk_locataire, ts_date_regularisation, periode_couverte, montant_regularisation, total_charges_provisionnees, total_charges_reelles, est_finale, est_forcee, note ) VALUES 
  ( 1000, '2024-03-31', '[2023-10-07, 2023-12-06]', 100.00, 30.00, 120.00, true, true, 'test' );

select regularisation_est_cloturable( 1000001 );

INSERT INTO charges ( fk_type_charge, date_emission, periode, montant, note ) VALUES 
    ( 1, '2024-12-31', '[2024-01-01,2024-11-30)',142.51, 'test' );
    ( 2, '2024-11-15', '[2024-10-04,2024-11-04)',207.39, 'test' ),
    ( 2, '2024-12-15', '[2024-11-04,2024-12-04)',300.77, 'test' ),
    ( 3, '2024-12-07', '[2024-10-06,2024-12-06)',142.51, 'test' );

    INSERT INTO charges ( fk_type_charge, date_emission, periode, montant, est_fractionnable ) VALUES 
    ( 6, '2023-12-07', '[2023-10-07, 2023-10-07)', 100, false );

delete from regularisation where fk_locataire = 6;


CREATE TABLE IF NOT EXISTS locataire_test ( LIKE locataire INCLUDING ALL );

-- should insert
INSERT INTO locataire( prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
  'Lorada', 'Pichon', 2, '[2023-12-12, 2024-02-24]', 340, 30, ''); 

-- should generate exclusion on chambre / periode_occupation overlap
INSERT INTO locataire( prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
  'Lorene', 'Dubois', 2, '[2024-02-24, 2024-02-24]', 350, 50, ''); 


-- should insert
INSERT INTO locataire( prenom, nom, numero_chambre, periode_occupation, loyer_mensuel_hc, provision_charge_mensuelle, note ) VALUES (
  'Billy', 'Banc', 1, '[2023-12-11, 2024-04-11]', 450, 30, ''); 

DROP TABLE IF EXISTS locataire_test;


RESET search_path;