-- skip for import
\set IMPORT_PAIEMENT 0
\if :IMPORT_PAIEMENT

-- IMPAYE : boucle qui incrémente les loyers de J. Dubien
-- ERROR :
insert into loyers_percus ( montant_percu, fk_location ) values ( 0, 54 );

-- OK COMPLET :
insert into loyers_percus ( montant_percu, fk_location ) values ( 100, 54 );
insert into loyers_percus ( montant_percu, fk_location ) values ( 169, 54 );
insert into loyers_percus ( montant_percu, fk_location ) values ( 390, 54 );

-- OK INCOMPLET :
insert into loyers_percus ( montant_percu, fk_location ) values ( 200, 54 );
insert into loyers_percus ( montant_percu, fk_location ) values ( 150, 54 );

-- PRO RATA INCOMPLET

-- OK SURPAIEMENT COMPLET :
insert into loyers_percus ( montant_percu, fk_location ) values ( 5000, 54 );
update loyers_periodes_reference set est_periode_due = true where id = 63689 and fk_location = 54 ;
insert into loyers_percus ( montant_percu, fk_location ) values ( 600, 54 );


-- LOCATION ID = 9
insert into loyers_percus ( montant_percu, fk_location ) values ( 219.35, 9 );
insert into loyers_percus ( montant_percu, fk_location ) values ( 400, 9 );
insert into loyers_percus ( montant_percu, fk_location ) values ( 13.33, 9 );


drop procedure if exists location_rattrapage_loyer;
create or replace procedure location_rattrapage_loyer() as 
$$
#variable_conflict use_column

declare
	id_location int;
	id_periode_ref int;
	ts_date_rcp date;
	ts_date_debut date;
	ts_date_fin_bail_reelle date;
	periode domain_periode_loyer;
	periode_fin domain_periode_loyer;
	jour_max_paiement_loyer int;
	montant_loyer_total numeric( 10,2 );
	montant_loyer_hc numeric( 10,2 );
	montant_charge numeric( 10,2 );	
	montant_caution numeric( 10,2 );
begin
	raise notice 'P_location_rattrapage_loyer';

	-- SET plpgsql.extra_warnings = 'all'; -- on ajoute des warnings au compilateur ( par ex shadowed variables / strict_multi_assignment / too_many_rows / all )
	-- SET plpgsql.extra_errors = 'all';

	jour_max_paiement_loyer = ( select current_setting( 'primmo.jour_max_paiement_loyer' ) );

	<< loop_locations >>
	for id_location, ts_date_fin_bail_reelle in select id, coalesce( date_liberation_paiement, upper( periode_occupation ) ) from location where id = 33 -- order by id asc limit 5
	loop
		-- rattraper le paiement des loyers
		-- maj loyers_periodes_references
		-- creation d'un paiement mensuel
		-- absence d'impayé
		-- !! SAUF : id_loc ( n, n, n )
				-- declarer periode en impaye ( array ? ] si null, 100% impayé
	
		if  id_location = 29 then
			-- Adriene THOMAS - aucun paiements + frais huissiers + perte caution + periode remise en etat
			-- impayé pur :
			perform location_creer_ou_actualiser_impaye ( 29 );
			continue loop_locations;

		else
			
			montant_caution = ( select montant_caution from location where id = id_location );
			raise notice 'id_location : %, jour_max_paiement_loyer : %, montant_caution : %', id_location, jour_max_paiement_loyer, montant_caution;
			insert into caution_percues ( fk_location, montant_percu ) values ( id_location, montant_caution );

			-- periode = ( select min( periode ) from loyers_periodes_reference where fk_location = id_location;
			<< loop_periodes >>
			for id_periode_ref, ts_date_debut, periode, montant_loyer_total, montant_loyer_hc, montant_charge in 
				select l.id, l.ts_date_debut, l.periode, l.loyer_complet, l.loyer_hc, l.loyer_charges
				from loyers_periodes_reference l 
				where fk_location = id_location order by id asc 
			loop
				-- on definit la date_rcp ideale du loyer
				ts_date_rcp = to_char( date_trunc( 'month', ts_date_debut ), 'YYYY-MM-DD' )::date + floor( random() * jour_max_paiement_loyer )::int; 

				-- impayés ...
				case
					when id_location = 33 then
						if periode = '2026_07' then
							raise notice 'IMPAYE J. DUBIEN';
							ts_date_rcp =  '2026-07-28';
							montant_loyer_total = 280;
							
							insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( ts_date_rcp, montant_loyer_total, id_location );
							continue loop_locations;
							-- insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2026-07-28', 280, 33 );

						end if;
						
					when id_location = 53 then
						raise notice 'IMPAYE ATTOUMANE';
						case 
							when periode = '2026_07' then
								continue loop_periodes;
							when periode = '2026_08' then
							montant_loyer_total = 700;
								-- continue loop_periodes;
							else 
								null;
						end case;
					else
						null;						
				end case;
				-- date aléatoire pour simuler la réalité

				raise notice 'id_periode_ref : %, ts_date_rcp : %, montant_loyer_total : %, ts_date_fin_bail_reelle : %', id_periode_ref, ts_date_rcp, montant_loyer_total, ts_date_fin_bail_reelle;
	
	 			periode_fin = coalesce( extraire_periode_from_date( ts_date_fin_bail_reelle ), extraire_periode_from_date( current_date ));
	
				if periode != periode_fin then
					insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( ts_date_rcp, montant_loyer_total, id_location );

				else
					raise notice 'CAS 1 - Fin de periode atteinte ( fin de bail ou date courante )';

					if ts_date_fin_bail_reelle is not null then
						raise notice 'CASE 1.1 - date fin de bail existe. MAJ loyers_periodes_reference, calcul des proratas et suppression des periodes inutiles.';
	
						montant_loyer_total = calculer_prorata( ts_date_fin_bail_reelle, 'S', montant_loyer_total );
						montant_loyer_hc = calculer_prorata( ts_date_fin_bail_reelle, 'S', montant_loyer_hc );
						montant_charge = calculer_prorata( ts_date_fin_bail_reelle, 'S', montant_charge );
	
						insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( ts_date_rcp, montant_loyer_total, id_location );
	
						update loyers_periodes_reference set
							ts_date_fin = ts_date_fin_bail_reelle,
							est_periode_reglee = true,
							est_prorata = true
						where id = id_periode_ref;
/*
							loyer_complet = montant_loyer_total,
							loyer_hc = montant_loyer_hc,
							loyer_charges = montant_charge,
							loyer_complet_recu = montant_loyer_total,
							loyer_hc_recu = montant_loyer_hc,
							loyer_charges_recu = montant_charge
*/
	
						delete from loyers_periodes_reference 
						where 
							fk_location = id_location
						and
							id > id_periode_ref;
	
					else
						raise notice 'CAS 1.2 - date courante atteinte';
						raise notice 'Bail en cours ...';
	
						insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( ts_date_rcp, montant_loyer_total, id_location );
/*	
						update loyers_periodes_reference set
							loyer_complet_recu = montant_loyer_total,
							loyer_hc_recu = montant_loyer_hc,
							loyer_charges_recu = montant_charge
						where id = id_periode_ref;
*/			
					end if;
	
					exit loop_periodes;

				end if;

		end loop;		

		end if;
		
		-- si absence d'impayé
		call location_mettre_a_jour_periode_impaye ( id_location );
		-- delete from impaye where fk_location = id_location;

	END LOOP;
end 
$$ LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_location_aft_insert IS E'ONE SHOT FUNCTION. Permet de rattraper les paiements de loyers. Utile à la création du compte.';
 call location_rattrapage_loyer();

/*
	Attoumane 07/2026 & regul en aout
	Dubien 07/2026  - paiment 280 € ( 20/07/2026 ) ( manque 170 € )
					- aout loyer reglé 100 %
					
*/					

	
insert into loyers_percus ( fk_location, ts_date_rcp, montant_percu, periode, montant_hc, charges, nb_jours_consommes ) values
( 33, '2026-07-08', 0, '2026_07', 0, 0, lire_dernier_jour_du_mois( DATE'2026-07-05' ) );

insert into loyers_percus ( fk_location, ts_date_rcp, montant_percu, periode, montant_hc, charges, nb_jours_consommes ) values
( 33, '2026-07-22', 280, '2026_07', 0, 0, lire_dernier_jour_du_mois( DATE'2026-07-05' ) );

insert into loyers_percus ( fk_location, ts_date_rcp, montant_percu, periode, montant_hc, charges, nb_jours_consommes ) values
( 33, '2026-08-04', 450, '2026_08', 0, 0, lire_dernier_jour_du_mois( DATE'2026-08-05' ) );

insert into loyers_percus ( fk_location, ts_date_rcp, montant_percu, periode, montant_hc, charges, nb_jours_consommes ) values
( 33, '2026-08-05', 170, '2026_07', 0, 0, lire_dernier_jour_du_mois( DATE'2026-08-05' ) );

-- select lire_dernier_jour_du_mois( '2026-07-05' );


\endif
--
--
--  PROVISIONNEMENT Gallois
insert into provisionnement ( fk_location, montant_total_attendu, type_provisionnement_initial, ts_date_debut, ts_date_fin_theorique, montant_periodique_attendu, note ) values 
( 11, 9123.75, 'a_posteriori', '2024-10-01', '2033-12-01', 70, 'Prises en charge des dégradations de Mr Johny Gallois, sous tutelle de l''UDAF. Validé par Mr Bouchekouia et le juge des tutelles référent. Sont exclues de la présente prise en charge, la période de vacance locative, la perte de valeur de l''argent ( inflation ), le temps et l''energie nécessaire à la gestion des travaux.' );


insert into provisionnements_percus ( fk_provisionnement, ts_date_rcp, montant_percu ) values 
( 1, '2024-09-06', 1426.75 );
-- PROVISIONNEMENT : boucle qui incrémente tous les paiements UDAF / Johny Gallois
DO
$$
declare
	date_deb date = ( select ts_date_debut from provisionnement where id = 1 );
	date_work date = date_add( date_deb, interval '1 month' );
	mensualite numeric( 10, 2 ) = ( select montant_periodique_attendu from provisionnement where id = 1 );
begin
 	WHILE current_date > date_work LOOP
		date_work =  date_add( date_work, interval '1 month' );
		
		execute 'insert into provisionnements_percus ( fk_provisionnement, ts_date_rcp, montant_percu ) values ( 1, $1, $2 )' 
		USING date_work, mensualite;
	END LOOP;
end $$;


-- >  PROVISIONNEMENT Lecroq
insert into provisionnement ( fk_location, montant_total_attendu, type_provisionnement_initial, ts_date_debut, ts_date_fin_theorique, montant_periodique_attendu, note ) values 
( 42, 25000, 'a_priori', '2026-08-01', '2036-08-01', 200, 'Prises en charge des dégradations de Mr Gérard Lecroq. Accord oral. Absence totale d''entretient et juqu''à 5 chiens dans le logement. PE ne ferme plus. Occupation abusive du jardin. Nombreuses détériorations dues et aux chiens et au manque d''entretient.' );
insert into provisionnements_percus ( fk_provisionnement, ts_date_rcp, montant_percu, type_paiement ) values 
( 2, '2026-08-11', 200.00, 'E' );

