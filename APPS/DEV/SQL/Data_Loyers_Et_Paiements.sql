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
#variable_conflict use_variable

declare
	id_location int;
	id_periode_ref int;
	ts_date_rcp date;
	ts_date_debut date;
	ts_date_fin_bail_reelle date;
	periode periode_locative;
	periode_fin periode_locative;
	periode_numero int;
	jour_max_paiement_loyer int;
	montant_loyer_total numeric( 10,2 );
	montant_loyer_hc numeric( 10,2 );
	montant_charge numeric( 10,2 );	
	montant_caution numeric( 10,2 );
	montant_reservation numeric( 10,2 );
	id_reservation int;
	nb_versement_caution int;
	v_note text = null;
begin
	raise notice '[ PROCEDURE ] P_location_rattrapage_loyer';

	SET plpgsql.extra_warnings = 'all'; -- on ajoute des warnings au compilateur ( par ex shadowed variables / strict_multi_assignment / too_many_rows / all )

	jour_max_paiement_loyer = ( select current_setting( 'primmo.jour_max_paiement_loyer' ) );
	raise notice E'\t [ VAR ] jour_max_paiement_loyer  : %', jour_max_paiement_loyer;

	raise notice E'\t [ LOOP START ] << locations >>';
	<< locations >>
	for id_location, ts_date_fin_bail_reelle in select id, coalesce( date_liberation_paiement, upper( periode_occupation ) - 1 ) from location order by id  --  where id <= 33 asc limit 5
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
			raise notice E'\t [ INFO ] Spécifique Adrien Thoams - Aucun loyer payé. Impayé pur, cloturé par une commission de surendettement, sans consultation créditeur.';
			-- TODO cloture type cloture
			call location_actualiser_paiement_defaut ( 29 );
			continue locations;
		else
			
			select 
				l.montant_caution, 
				l.caution_nb_versement_initial, 
				r.id, 
				r.montant_percu
			into montant_caution, nb_versement_caution, id_reservation, montant_reservation
			from location l 
			left outer join reservation_percues r on l.fk_reservation = r.id
			where l.id = id_location 
			limit 1;

			raise notice E'\t [ VARS ] id_location : %, jour_max_paiement_loyer : %, montant_caution : %, nb_versement_caution : %', id_location, jour_max_paiement_loyer, montant_caution, nb_versement_caution;

			-- gestion des cautions et du nb de versement
			montant_caution = montant_caution / nb_versement_caution;
			
			raise notice E'\t [ LOOP START ] << periodes  >>';
			<< periodes >>
			for id_periode_ref, ts_date_debut, periode, periode_numero, montant_loyer_total, montant_loyer_hc, montant_charge in 
				select l.id, l.ts_date_debut, l.periode, l.periode_numero, l.loyer_complet, l.loyer_hc, l.loyer_charges
				from loyers_periodes_reference l 
				where fk_location = id_location order by id asc 
			loop
				-- on definit la date_rcp ideale du loyer
				ts_date_rcp = to_char( date_trunc( 'month', ts_date_debut ), 'YYYY-MM-DD' )::date + floor( random() * jour_max_paiement_loyer )::int; 

				-- gestion de la reservatin pour eviter les avances de treso
				if periode_numero = 1 and montant_reservation is not null then
					raise notice E'\t [ INFO ] premiere periode. Reservation trouvée...';
					if montant_loyer_total >= montant_reservation  then
						raise notice E'\t [ INFO ] on déduit % du premier loyer.', montant_reservation;

						v_note = montant_reservation || ' € déduit du 1er loyer ( initial : ' || montant_loyer_total || ' € )';
						montant_loyer_total = montant_loyer_total - montant_reservation;
		
					else 
						raise notice E'\t [ INFO ] on déduit % de la premiere caution.', montant_caution ;

						v_note = montant_reservation || ' € déduit du 1er versement de caution ( montant initial : ' || montant_caution || ' € )';
						montant_caution = montant_caution - montant_reservation;
					end if;
				end if;

				-- on est ds les premiers mois ( la caution est due )
				raise notice E'\t [ --------------------------------------------------- INFO ] Ajout de la caution au loyer ( montant_caution : %, nb_versement_caution : % )', montant_caution, nb_versement_caution	;
				if nb_versement_caution > 0 then
					raise notice E'\t [ --------------------------------------------------- IN';
					insert into caution_percues ( fk_location, montant_percu, note ) values ( id_location, montant_caution, v_note );
					-- montant_loyer_total = montant_loyer_total + montant_caution;
					nb_versement_caution = nb_versement_caution - 1;
				end if;


				raise notice E'\t [ VARS ] ts_date_rcp : %, montant_caution : %, montant_loyer_total : %, ', ts_date_rcp, montant_caution, montant_loyer_total;
				-- impayés ...
				case
					when id_location = 33 then

						if periode = '2026_07' then
							raise notice E'\t [ SPECIAL ] IMPAYE J. DUBIEN';
							ts_date_rcp =  '2026-07-28';
							montant_loyer_total = 280;
							
							insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( ts_date_rcp, montant_loyer_total, id_location );
							continue periodes;
						end if;
/*
						if periode = '2026_09' then
							continue periodes;
						end if;
*/
/*
					when id_location = 52 then
						raise notice E'\t [ SPECIAL ] LOCATION GARAGE -> PAIEMENT ANNUEL UNIQUE';
						insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( '2026-01-07', 500, id_location );

						exit locations;
*/
					when id_location = 53 then
						raise notice E'\t [ SPECIAL ] IMPAYE ATTOUMANE';
						case 
							when periode = '2026_07' then
								continue periodes;
							when periode = '2026_08' then
								montant_loyer_total = 700;
								insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location ) values ( ts_date_rcp, montant_loyer_total, id_location );

								continue periodes;
							else 
								null;
						end case;
					else
						null;						
				end case;
				-- date aléatoire pour simuler la réalité

				raise notice E'\t [ VARS ] id_periode_ref : %, ts_date_rcp : %, montant_loyer_total : %, ts_date_fin_bail_reelle : %', id_periode_ref, ts_date_rcp, montant_loyer_total, ts_date_fin_bail_reelle;
	
	 			periode_fin = coalesce( extraire_periode_from_date( ts_date_fin_bail_reelle ), extraire_periode_from_date( current_date ));
	
				if periode != periode_fin then
					raise notice E'\t [ INFO ] CAS 0 - mensualité intermédiaire';
					insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location, note ) values ( ts_date_rcp, montant_loyer_total, id_location, v_note );

				else
					raise notice E'\t [ INFO ] CAS 1 - Fin de periode atteinte ( fin de bail ou date courante )';

					if ts_date_fin_bail_reelle is not null then
						raise notice E'\t [ INFO ] CASE 1.1 - date fin de bail existe. MAJ loyers_periodes_reference, calcul des proratas et suppression des periodes inutiles.';
	
						raise notice E'\t [ INFO ] PRE CALCUL PRO RATA : montant_loyer_total : %, montant_loyer_hc : %, montant_charge : %', montant_loyer_total, montant_loyer_hc, montant_charge;

						-- montant_loyer_total = calculer_prorata( ts_date_fin_bail_reelle, 'S', montant_loyer_total );
						-- montant_loyer_hc = calculer_prorata( ts_date_fin_bail_reelle, 'S', montant_loyer_hc );
						-- montant_charge = calculer_prorata( ts_date_fin_bail_reelle, 'S', montant_charge );
						-- raise notice 'POST CALCUL PRO RATA : montant_loyer_total : %, montant_loyer_hc : %, montant_charge : %', montant_loyer_total, montant_loyer_hc, montant_charge;

						insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location, note ) values ( ts_date_rcp, montant_loyer_total, id_location, v_note );
	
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
						raise notice E'\t [ INFO ] CAS 1.2 - date courante atteinte';
						raise notice E'\t [ INFO  ] Bail en cours ...';
	
						insert into loyers_percus ( ts_date_rcp, montant_percu, fk_location, note ) values ( ts_date_rcp, montant_loyer_total, id_location, v_note );
/*	
						update loyers_periodes_reference set
							loyer_complet_recu = montant_loyer_total,
							loyer_hc_recu = montant_loyer_hc,
							loyer_charges_recu = montant_charge
						where id = id_periode_ref;
*/			
					end if;
	
					exit periodes;

				end if;
		
				-- pour simuler le versement partiel des cautions
				nb_versement_caution = nb_versement_caution - 1;

		raise notice E'\t [ LOOP ITERATION ] << periodes >>';
		end loop;		
		raise notice E'\t [ LOOP END ] << periodes >>';

		end if;
		
		perform location_consommer_reserve_disponible( id_location );

		raise notice E'\t [ LOOP ITERATION ] << locations >>';
	END LOOP;
	raise notice E'\t [ LOOP END ] << locations >>';
end 
$$ LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON procedure location_rattrapage_loyer IS E'ONE SHOT FUNCTION. Permet de rattraper les paiements de loyers. Utile à la création du compte.';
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

