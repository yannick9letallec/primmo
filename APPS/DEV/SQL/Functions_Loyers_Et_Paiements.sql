/* FUNCTIONS :
 * 		location_creer_ou_actualiser_impaye
 * 		location_impaye_est_en_cours
 * 		calcul_nb_jours_prorata
 * 		location_mettre_a_jour_periode_dues
 * 		calculer_prorata
 * 
 * 		F : f_bef_ins_caution_percues / T : t_bef_ins_caution_percues
 * 		F : f_aft_ins_caution_percues / T : t_aft_ins_caution_percues
 * 		F : f_bef_ins_provisionnement / T : t_bef_ins_provisionnement
 * 		F : f_aft_upd_provisionnement / T : t_aft_upd_provisionnement
 * 		F : f_bef_ins_upd_provisionnements_percus / T : t_bef_ins_upd_provisionnements_percus
 * 		F : f_bef_ins_upd_loyers_percus / T : t_bef_ins_upd_loyers_percus
 * 
 *
 *
 * INFOS :
 * 		En cas d'impayé / paiement partiel, les loyers percu viennent s'ajouter, jusqu'a completer une période.
 * 		Les trop percu sont considérés en avance
 * 
 */
 

---- TRIGGERS & FUNCTIONS
--
-- CAUTION_PERCUES
--
drop function IF EXISTS f_bef_ins_caution_percues cascade;
create or replace function f_bef_ins_caution_percues()
returns trigger
as $$
	declare
		montant_caution_deja_percu numeric( 10, 2 ) = ( select coalesce( sum( montant_percu ), 0 ) from caution_percues where fk_location = new.fk_location );
		montant_caution_attendu numeric( 10, 2 ) = ( select montant_caution from location where id = new.fk_location );
		montant_caution_restant_du numeric( 10, 2 ) = ( select montant_caution_attendu - montant_caution_deja_percu );
		avance_disponible numeric( 10, 2 );
	begin
		raise notice 'T_FONCTION : f_bef_ins_caution_percues';
		raise info E'\t [ VARS ] : montant_caution_attendu  : %, montant_caution_deja_percu : %, montant_caution_restant_du : %', montant_caution_attendu, montant_caution_deja_percu, montant_caution_restant_du;

		if new.montant_percu = montant_caution_restant_du then
			raise notice E'\t new.montant_percu = montant_caution_restant_du';

			update location set est_caution_percue = true where id = new.fk_location;
		elsif new.montant_percu > montant_caution_restant_du then
			SET CONSTRAINTS c_fk_caution_percue DEFERRED;

			avance_disponible  = new.montant_percu - montant_caution_restant_du;

			raise notice E'\t [ VAR ] avance_disponible  : %', avance_disponible;
			raise notice E'\t new.montant_percu > montant_caution_restant_du';
			raise notice E'\t MAJ location : est_caution_percue = true, avance_tresorerie_disponible = avance_tresorerie_disponible + avance_disponible';
 			raise notice E'\t MAJ map_loyer_percu_and_periode_reference_or_avance : avance_tresorerie_rendue_disponible = avance_disponible';
		
			update location set est_caution_percue = true,
				avance_tresorerie_disponible = avance_tresorerie_disponible + avance_disponible 
			where id = new.fk_location;

			insert into map_loyer_percu_and_periode_reference_or_avance ( fk_caution_percue, avance_tresorerie_rendue_disponible ) values ( new.id, avance_disponible );  
		end if; 

		return new;
	end
$$ language plpgsql set search_path to primmo security definer strict; 

drop trigger IF EXISTS t_bef_ins_caution_percues ON caution_percues;
create or replace trigger t_bef_ins_caution_percues
before insert on caution_percues
for each row execute function f_bef_ins_caution_percues();
comment on trigger t_bef_ins_caution_percues ON caution_percues is E'TRIGGER. Permet de déterminer si la caution est réglée. Notament ds le cas des baux meublé ou la caution ( 2 * le loyer hc ) génère des demandes de fractionnement de paiement. Les surpaiements sont considérés en avance de trésorerie.';
--
drop function IF EXISTS f_aft_ins_caution_percues cascade;
create or replace function f_aft_ins_caution_percues()
returns trigger
as $$
	declare
		nb_versement int = ( select count( id ) from caution_percues where fk_location = new.fk_location );
	begin

		raise notice 'T_FONCTION : f_aft_ins_caution_percues';
		raise info '[ VARS ] : nb_versement  : %', nb_versement;

		update location set caution_nb_versement_reel = nb_versement where id = new.fk_location;

		return new;
	end
$$ language plpgsql set search_path to primmo security definer strict; 

drop trigger IF EXISTS t_aft_ins_caution_percues ON caution_percues;
create or replace trigger t_aft_ins_caution_percues
after insert on caution_percues
for each row execute function f_aft_ins_caution_percues();
comment on trigger t_aft_ins_caution_percues ON caution_percues is E'TRIGGER. MAJ le nb de versement réels de la caution.';

--
-- PROVISIONNEMENT_PERCUS
--
drop function IF EXISTS f_bef_ins_provisionnement;
create or replace function f_bef_ins_provisionnement ()
returns trigger
as $$
	begin
		raise notice 'T_FUNCTION : f_bef_ins_provisionnement';

		-- maj : provisionnement.montant_restant_a_percevoir = provisionnement.montant_total_attendu - new.montant_recu
		new.montant_restant_a_percevoir = new.montant_total_attendu;

		return new;
	end
$$ language plpgsql set search_path to primmo security definer strict;

drop trigger if exists t_bef_ins_provisionnement on provisionnement;
create or replace trigger t_bef_ins_provisionnement
before insert on provisionnement
for each row execute function f_bef_ins_provisionnement();
comment on trigger t_bef_ins_provisionnement ON provisionnement is 'TRG . Pour initialisation, maj du champ : montant_restant_a_percevoir = montant_total_attendu ).';
--
drop function IF EXISTS f_bef_upd_provisionnement;
create or replace function f_bef_upd_provisionnement ()
returns trigger
as $$
	declare
		somme_deja_rembourse numeric( 10,2 ) = old.montant_total_attendu - old.montant_restant_a_percevoir;
	begin
		raise notice 'T_FUNCTION : f_bef_upd_provisionnement';

		new.montant_restant_a_percevoir = new.montant_total_attendu - somme_deja_rembourse;

		return new;
	end
$$ language plpgsql set search_path to primmo security definer strict;

drop trigger if exists t_bef_upd_provisionnement on provisionnement;
create or replace trigger t_bef_upd_provisionnement
before update of montant_total_attendu on provisionnement
for each row  
when ( new.montant_total_attendu is distinct from old.montant_total_attendu ) 
execute function f_bef_upd_provisionnement();
comment on trigger t_bef_upd_provisionnement ON provisionnement is 'TRIGGER. Si update du montant_total_attendu ( chiffrage revu à la hausse ou à la baisse ) maj de montant_restant_a_percevoir en reportant le delta existant ( soit les sommes deja remboursées ).';
--
drop function IF EXISTS f_bef_ins_upd_provisionnements_percus;
create or replace function f_bef_ins_upd_provisionnements_percus()
returns trigger
as $$
	declare
		n bigint;
		pg_c text;
		date_debut date;
		v_montant_restant_a_percevoir numeric( 10, 2 );
	begin
		raise notice 'T_FUNCTION : f_bef_ins_upd_provisionnements_percus';

		raise notice 'Trigger Fired : schema : %, table : %, id : %', TG_TABLE_SCHEMA, TG_TABLE_NAME, new.id;
		
		-- maj du restant_du
		update provisionnement set montant_restant_a_percevoir = ( montant_restant_a_percevoir - new.montant_percu ) 
		where id = new.fk_provisionnement 
		returning montant_restant_a_percevoir into v_montant_restant_a_percevoir;
		
		if v_montant_restant_a_percevoir <= 0 then 
			raise notice 'Le provisionnement id : % est cloturable.', new.fk_provisionnement;

			-- !! contrainte CHECK à respecter ( (ts_date_fin_reelle IS NOT NULL) = est_cloture ) :
			update provisionnement 
				set est_cloture = true, ts_date_fin_reelle = current_date
			where id = new.fk_provisionnement;

			-- NOTIFY ?
			raise notice 'Le provisionnement id : % est cloturé.', new.fk_provisionnement;

		end if;

		-- TODO : maj est_regulier ( le paiement mensuel est honoré )
		-- date_debut = ( select ts_date_debut from provisionnement where id = new.fk_provisionnement );

		GET DIAGNOSTICS n = ROW_COUNT;
		GET DIAGNOSTICS pg_c = PG_CONTEXT;
		raise notice 'NB liges affectées : %, context : %', n, pg_c;

		return new;
	end
$$ language plpgsql set search_path to primmo security definer strict; 

drop trigger if exists t_bef_ins_upd_provisionnements_percus on provisionnements_percus;
create or replace trigger t_bef_ins_upd_provisionnements_percus
before insert or update on provisionnements_percus
for each row execute function f_bef_ins_upd_provisionnements_percus();

comment on trigger t_bef_ins_upd_provisionnements_percus ON provisionnements_percus is 'TRIGGER. Trigger qui sert à actualiser, suite à paiement, la table provisionnement / montant_restat_a_percevoir.';
--
-- LOYER_PERCUS
--
drop function IF EXISTS f_bef_ins_loyers_percus;
create or replace function f_bef_ins_loyers_percus()
returns trigger
as $$
	begin
		raise notice 'T_FONCTION : f_bef_ins_loyers_percus';

		raise notice '[ ! ] Mise à jour des marquers ds loyer_periode_reference ( periode_dues, periode_impaye ).';
		call location_mettre_a_jour_periode_dues ( new.fk_location );
		call location_mettre_a_jour_periode_impaye ( new.fk_location );

		return new;
	end
$$ language plpgsql set search_path to primmo security definer strict; 


drop trigger IF EXISTS t_bef_ins_loyers_percus ON loyers_percus;
create or replace trigger t_bef_ins_loyers_percus 
before insert on loyers_percus
for each row execute function f_bef_ins_loyers_percus();
comment on trigger t_bef_ins_loyers_percus ON loyers_percus is E'TRIGGER. 1 : maj periode dues et/ou en impayes. 2 :  : creer / actualiser impaye.';
--
drop function IF EXISTS f_aft_ins_loyers_percus;
create or replace function f_aft_ins_loyers_percus()
returns trigger
as $$
	declare
		v_somme_disponible numeric( 10, 2 ) = new.montant_percu;
		v_loyer_complet numeric( 10,2 );
		v_loyer_hc numeric( 10,2 ) = 0;
		v_loyer_charges numeric( 10,2 ) = 0;
		v_loyer_complet_recu numeric( 10,2 ) = 0;
		v_somme_affecte numeric( 10, 2 );
		v_nouveau_loyer_complet_recu numeric( 10,2 );
		v_nom_locataire text;
		v_date_fin_bail date;
		v_id_impaye int;
		v_impaye_solde numeric( 10, 2 );
		v_nb_jours_consommes int;
		v_id_periode_ref int;
		v_periode_numero int;
		v_periode domain_periode_loyer;
		v_pourcentage_periode numeric;
		v_est_periode_reglee boolean = false;
		v_periode_solde numeric( 10,2 );
		v_est_prorata boolean = false;
		v_est_caution_percue boolean;
		v_caution_initiale numeric( 10, 2 );
		v_caution_solde numeric( 10, 2 );
		v_id_caution_percue numeric( 10, 2 );
		v_id_reservation int;
		v_reservation_a_reintegrer numeric( 10, 2 );
	begin	
		raise notice '[ T_FONCTION ] : f_aft_ins_loyers_percus';
		raise notice ' NEW : %', to_jsonb( NEW ); 

		if v_somme_disponible = 0 then
			raise exception '[ ERROR ] MONTANT PERCU = 0. Somme non acceptée en paiement.';
		end if;

		-- selection des données de travail
		-- 2.1 : selection des infos de location
		select 
			upper( l.periode_occupation ) as date_fin_bail,
			concat_ws( ' ', p.nom, p.prenom ),
			l.est_caution_percue,
			l.montant_caution,
			l.montant_caution - ( select coalesce( sum( cp.montant_percu ), 0 ) from caution_percues cp where fk_location = l.id ) as montant_caution_restant_du
			-- i.id as id_impaye,
			-- i.montant_restant_du as impaye_montant_restant_du  
		into v_date_fin_bail, v_nom_locataire, v_est_caution_percue, v_caution_initiale, v_caution_solde
		from location l
		inner join personas p on p.id = l.fk_personas
		where l.id = new.fk_location;
		-- , v_id_impaye, v_impaye_solde
		-- ( i.est_impaye_cloture is false or i.est_impaye_cloture is null ) 
		-- left outer join impaye i on i.fk_location = l.id 

		raise notice 'INFO LOCATAIRE' USING
		DETAIL = concat_ws( ' ', 'nom_locataire : ', v_nom_locataire, ', v_est_caution_percue : ', v_est_caution_percue, ', v_caution_initiale : ', v_caution_initiale, ', v_caution_solde : ', v_caution_solde, ', date_fin_bail : ', v_date_fin_bail, ', id_impaye : ', v_id_impaye ),
		HINT = '-';

		-- gestion de la reservation
		-- info de reservation eventuelle
		select r.id, coalesce( r.montant_percu, 0 ) as montant_reservation
			into v_id_reservation, v_reservation_a_reintegrer
		from location l inner join reservation_percues r on l.fk_reservation = r.id 
		where l.id = new.fk_location and not r.est_reintegree;

		if v_reservation_a_reintegrer > 0 then
			raise notice 'RESERVATION A DEDUIRE : v_reservation_a_reintegrer : %', v_reservation_a_reintegrer;
			v_somme_disponible = v_somme_disponible + v_reservation_a_reintegrer; -- on réintègre le montant percu pour la reservation ds le disponible

			update reservation_percues set est_reintegree = true where id = v_id_reservation;
			insert into map_loyer_percu_and_periode_reference_or_avance ( fk_loyers_percus, fk_reservation_reintegree, montant_affecte ) values 
			( new.id, v_id_reservation, v_reservation_a_reintegrer );

		else
			raise notice 'PAS DE RESERVATION A DEDUIRE'; 
		end if;

		-- tant qu'une somme est disponible on essaye de l'affecter
		raise notice '[ LOOP START ] PAIEMENT. v_somme_disponible : %', v_somme_disponible;
		<< surpaiement_loop >>
		while v_somme_disponible > 0 loop

			-- infos sur le loyer ( colonne / temporelle )
			select
				id,
				periode_numero,
				periode,
				loyer_complet,
				loyer_hc,
				loyer_charges,
				coalesce( loyer_complet_recu, 0 ) as loyer_complet_recu
			into v_id_periode_ref, v_periode_numero, v_periode, v_loyer_complet, v_loyer_hc, v_loyer_charges, v_loyer_complet_recu
			from loyers_periodes_reference
			where 
				est_periode_due is true 
				and est_periode_reglee is false
				and fk_location = new.fk_location
			order by id asc limit 1;

			if not found then
				raise notice '[ LOOP END ] Toutes les périodes dues sont réglées';
				exit surpaiement_loop;
			end if; 

			v_periode_solde = v_loyer_complet - v_loyer_complet_recu;

			raise notice '[ VARS ] : v_id_periode_ref : %, v_periode_numero : %, v_periode : %, v_periode_solde : %, v_loyer_complet : %, v_loyer_hc : %, v_loyer_charges : %, v_loyer_complet_recu : %', 
			v_id_periode_ref, v_periode_numero, v_periode, v_periode_solde, v_loyer_complet, v_loyer_hc, v_loyer_charges, v_loyer_complet_recu;

			-- 1 - gestion du loyer
			if v_somme_disponible >= v_periode_solde then 
				raise notice 'v_somme_disponible >= v_periode_solde - NOOP ( les montants recus correspondent à minima aux montants attendus )';
	
				v_nouveau_loyer_complet_recu = v_periode_solde + v_loyer_complet_recu;
				
				v_somme_disponible = v_somme_disponible - v_periode_solde;
				v_somme_affecte = v_periode_solde;
				v_est_periode_reglee = true;

			else 
				raise notice 'v_somme_disponible < v_periode_solde';

				v_nouveau_loyer_complet_recu = v_loyer_complet_recu + v_somme_disponible;

				v_loyer_hc = 0;
				v_loyer_charges = 0;

				v_somme_affecte = v_somme_disponible ;
				v_somme_disponible = 0;
	
			end if;

			-- pour normaliser le loyer et les charges, une fois que le loyer complet est recu
			if v_nouveau_loyer_complet_recu = v_loyer_complet then
				v_loyer_hc =  v_loyer_hc;
				v_loyer_charges = v_loyer_charges;
				v_est_periode_reglee = true;
			end if;


			raise notice 'INFO PERIODE EN COURS' USING
			DETAIL = concat_ws(' ', ' montant_loyer_total : ', v_loyer_complet, ', v_loyer_hc : ', v_loyer_hc, ', montant_charge : ', v_loyer_charges,', montant_loyer_total_attendu : ', v_periode_solde, ', v_somme_affecte : ', v_somme_affecte ),
			HINT = '-';

			raise notice 'INFO PAIEMNT ' USING
			DETAIL = concat_ws( ' ', 'v_somme_disponible : ', v_somme_disponible, ', v_somme_disponible : ', v_somme_disponible ),
			HINT = '-';

			update loyers_periodes_reference set
				fk_impaye = v_id_impaye,  
				loyer_complet_recu = v_nouveau_loyer_complet_recu,
				loyer_hc_recu = v_loyer_hc,
				loyer_charges_recu = v_loyer_charges,
				est_periode_reglee = v_est_periode_reglee
			where id = v_id_periode_ref;
		
			v_pourcentage_periode = ( v_somme_affecte::numeric / v_loyer_complet::numeric )::numeric( 10, 2 ) * 100; 
			raise notice '[ !! ] insertion ds map_loyer_percu_and_periode_reference_or_avance' using 	
					DETAIL = concat_ws( ' ', 'periode : ', v_periode, ', pourcentage_periode : ', v_pourcentage_periode ),
					HINT = '-';
 
			insert into map_loyer_percu_and_periode_reference_or_avance ( fk_loyers_percus, fk_loyers_periodes_reference, montant_affecte, pourcentage_periode  ) values 
			( new.id, v_id_periode_ref, v_somme_affecte, v_pourcentage_periode );

			raise notice '[ !! ] v_somme_disponible  : %', v_somme_disponible ;

			-- 2 - gestion de la reservation ( a soustraire 1 fois du montant attendu )
			-- meme si cela est géré hors SI, le montant de la reservation est bien à déduire des sommes attendues
			-- a priori reservation et caution sont des éléments financiers pris en compte au début du bail ( sur les premiers mois ) 
			-- avec ce mode de gestion, la reservation est considérée comme une avance de caution
			if v_caution_solde > 0 and v_somme_disponible > 0 then
				raise notice 'Caution a encaisse. Reste du : %', v_caution_solde; 
				
				-- gestion de la caution
				if v_somme_disponible >= v_caution_solde then
					v_somme_affecte = v_caution_solde;
					v_somme_disponible = v_somme_disponible - v_somme_affecte;
				else
					v_somme_affecte = v_somme_disponible; 
					 v_somme_disponible = 0;
				end if;

				insert into caution_percues ( montant_percu, fk_location ) values ( v_somme_affecte, new.fk_location ) returning id into v_id_caution_percue;
				insert into map_loyer_percu_and_periode_reference_or_avance ( fk_caution_percue, fk_loyers_percus, montant_affecte ) values 
					( v_id_caution_percue, new.id, v_somme_affecte );

			end if;

			v_est_periode_reglee = false;
			raise notice E'\n --- \n [ ! ] v_somme_disponible  : %. \n ---' , v_somme_disponible;

		end loop;
		raise notice '[ LOOP END ] PAIEMENT';
		raise notice '[ ! ] v_somme_disponible  : %' , v_somme_disponible;


		raise notice '[ ! ] Recherche si trop percu pour alimenter l''avance de trésorerie';
		if v_somme_disponible > 0 OR v_id_periode_ref is null then
			raise notice 'SURPAIEMENT détecté. Reste v_somme_disponible : %.', v_somme_disponible;
			raise notice 'Imputation du reste du paiement sur la réserve disponible ( locataire : %, montant : % ).', v_nom_locataire, v_somme_disponible;

			update location set avance_tresorerie_disponible = avance_tresorerie_disponible + v_somme_disponible   
			where id = new.fk_location;

			insert into map_loyer_percu_and_periode_reference_or_avance ( fk_loyers_percus, avance_tresorerie_rendue_disponible ) values 
			( new.id, v_somme_disponible );			
		else
			raise notice '[ ! ] NOOP - Pas d''avance de trésorerie';
		end if;
	
		raise notice '[ ! ] Mise à jour des impayés ( maj ou creation )';
		perform location_creer_ou_actualiser_impaye(  new.fk_location );		

		return new;
	end
$$ language plpgsql set search_path to primmo set plpgsql.extra_warnings to 'all' SET plpgsql.extra_errors = 'all' security definer strict;
comment on function f_aft_ins_loyers_percus is 'T_FUNCTION. Gere les surpaiement, le paiement de la caution et la gestion des avances de tresorerie';


drop trigger IF EXISTS t_10_aft_ins_loyers_percus ON loyers_percus;
create or replace trigger t_10_aft_ins_loyers_percus 
after insert on loyers_percus
for each row execute function f_aft_ins_loyers_percus();
comment on trigger t_10_aft_ins_loyers_percus ON loyers_percus is E'TRIGGER. PLusieurs objectifs : 
	0 - maj des periodes dues dans la table loyers_periodes_reference. \n
	1 - si loyer partiel création d''un impayé. \n';


DROP function IF EXISTS f_aft_ins_loyers_percus_mettre_a_jour_periode_impaye CASCADE;
CREATE OR REPLACE function f_aft_ins_loyers_percus_mettre_a_jour_periode_impaye ()
returns trigger AS $$
	declare
		v_jour_impaye int = ( select current_setting( 'primmo.jour_consideration_impaye', true ) );
		v_date_pour_impaye date = ( select to_date( to_char(  new.ts_date_rcp, 'YYYY-MM' ) || '-' || v_jour_impaye , 'YYYY-MM-DD' ) );
		-- v_periode domain_periode_loyer = ( select extraire_periode_from_date( current_date )  );
	BEGIN
		raise notice 'PROCEDURE : location_mettre_a_jour_periode_impaye';

		if new.ts_date_rcp >= v_date_pour_impaye then
			raise notice 'date courante > jour impaye. Ttes les periodes dues st considérées en impayée si loyer est absent'; 
			update loyers_periodes_reference set est_periode_en_impaye = not est_periode_reglee
				where fk_location = p_id_location and periode <= v_periode; 
					
		else
			raise notice 'date courante < jour impaye. Ttes les periodes dues a partir du mois précédent st considérées en impayée si loyer est absent';
			update loyers_periodes_reference set est_periode_en_impaye = not est_periode_reglee
				where fk_location = p_id_location and periode < v_periode;
		end if;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER;
COMMENT ON function f_aft_ins_loyers_percus_mettre_a_jour_periode_impaye  IS E'HELPER FUNCTION. Meca 1 : Mets à  jour les periodes en impayé ds la table loyers_periodes_reference ). \n
	A terme, un autre MECA doit exister via pg_durable ( cron schedule )';


drop trigger IF EXISTS t_20_aft_ins_loyers_percus_mettre_a_jour_periode_impaye ON loyers_percus;
create or replace trigger t_20_aft_ins_loyers_percus_mettre_a_jour_periode_impaye 
after insert on loyers_percus
for each row execute function f_aft_ins_loyers_percus_mettre_a_jour_periode_impaye();
comment on trigger t_20_aft_ins_loyers_percus_mettre_a_jour_periode_impaye ON loyers_percus is E'TRIGGER. maj des periodes dues periodes d''impayé.';


--
-- LOYERS PERIODES REFERENCE
-- 
DROP FUNCTION IF EXISTS f_bef_upd_loyers_periodes_reference( ) CASCADE;
CREATE OR REPLACE FUNCTION f_bef_upd_loyers_periodes_reference( )
returns trigger 
AS $$ 
	declare
		v_montant_reserve_tresorerie numeric( 10, 2 ) = ( select avance_tresorerie_disponible from location where id = new.fk_location );
		v_tresorerie_imputee numeric( 10, 2 );
		v_pourcentage_periode numeric( 10, 2 );
	BEGIN
		raise notice 'T_FONCTION : f_bef_upd_loyers_periodes_reference'; 
		raise notice 'recherche avance de trésorerie' using
			DETAIL = concat_ws( ' ', 'v_montant_reserve_tresorerie', v_montant_reserve_tresorerie ),
			HINT = '-';

		if v_montant_reserve_tresorerie > 0 then 
			raise notice 'avance de trésorerie à imputer ...';
			if new.est_periode_due and not new.est_periode_reglee then

				if v_montant_reserve_tresorerie >= new.loyer_complet then
					raise notice 'MONTANT RESERVE DISPO > montant_loyer_complet - NOOP ( les montants recus correspondent aux montants attendus )';

					v_tresorerie_imputee = new.loyer_complet;

					new.loyer_complet_recu = v_tresorerie_imputee;
					new.loyer_hc_recu = new.loyer_hc;
					new.loyer_charges_recu = new.loyer_charges;
					new.est_periode_reglee = true;			

				elsif v_montant_reserve_tresorerie <= new.loyer_hc then
					raise notice 'MONTANT RESERVE DISPO <= montant_loyer_hc';
					v_tresorerie_imputee = v_montant_reserve_tresorerie; 

					new.loyer_complet_recu = v_tresorerie_imputee;
					new.loyer_hc_recu = v_tresorerie_imputee;
					new.loyer_charges_recu = 0;

				elsif ( v_montant_reserve_tresorerie > new.loyer_hc ) and ( v_montant_reserve_tresorerie <= new.loyer_hc ) then
					raise notice 'MONTANT RESERVE DISPO  > montant_loyer_hc && MONTANT RESERVE DISPO < montant_loyer_total';
		
					v_tresorerie_imputee = v_montant_reserve_tresorerie; 
					
					new.loyer_complet_recu = v_tresorerie_imputee;
					new.loyer_hc_recu = new.loyer_hc;
					new.loyer_charges_recu = new.montant_percu - new.loyer_hc;		 

				end if;

				v_pourcentage_periode = ( v_tresorerie_imputee::numeric / new.loyer_complet::numeric )::numeric( 10, 2 ) * 100;
				insert into avances_tresorerie_consomee ( montant_percu, fk_location, fk_loyers_periodes_reference, pourcentage_periode ) values 
				( v_tresorerie_imputee, new.fk_location, new.id, v_pourcentage_periode );

				update location 
					set avance_tresorerie_disponible = avance_tresorerie_disponible - v_tresorerie_imputee
					where id = new.fk_location;
		
			end if;	
		else
			raise notice 'pas d''avance de trésorerie à imputer ... NOOP';	
		end if;

		raise notice 'T_FONCTION END : f_bef_upd_loyers_periodes_reference'; 
		return new;
	end 
$$ language plpgsql set search_path to primmo security definer strict;

drop trigger IF EXISTS t_bef_upd_loyers_periodes_reference ON loyers_periodes_reference;
create or replace trigger t_bef_upd_loyers_periodes_reference
before update of est_periode_due, est_periode_en_impaye on loyers_periodes_reference
for each row 
	when ( new.est_periode_due is distinct from old.est_periode_due or new.est_periode_en_impaye is distinct from old.est_periode_en_impaye )
execute function f_bef_upd_loyers_periodes_reference();
comment on trigger t_bef_upd_loyers_periodes_reference ON loyers_periodes_reference is E'TRIGGER. Lorsqqu''une période de reference est maj, on cherche à savoir si de la trésorerie est disponible. \n
	SI OUI : On essaye de régler le loyer avec. \n
	SI NON : NOOP';


---
--- FUNCIONS
---
DROP FUNCTION IF EXISTS calcul_nb_jours_prorata( date, text ) CASCADE;
CREATE OR REPLACE FUNCTION calcul_nb_jours_prorata( d date, type_prorata text, out nb_jours int )
AS $$ 
	BEGIN
		raise notice 'FUNCTION : calcul_nb_jours_prorata';

		case
			when type_prorata = 'E' then
				nb_jours = lire_dernier_jour_du_mois( d ) - extract( day from d ) + 1; 
			when type_prorata = 'S' then
				nb_jours = extract( day from d );
		end case;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER strict IMMUTABLE;
COMMENT ON FUNCTION calcul_nb_jours_prorata IS E'HELPER FUNCTION. Renvoi le nombre de jours ''consommés'' dans le mois. \n
	Utile pour les mois d''arrivée et de sortie. \n 
	Gère les cas spécifiques : Entrée le 01, sortie le 30 ou 31 ( dernier jour du mois ).';
select calcul_nb_jours_prorata( '2026-09-01', 'S' );


DROP FUNCTION IF EXISTS calculer_prorata( date, text, numeric ) CASCADE;
CREATE OR REPLACE FUNCTION calculer_prorata( p_date date, p_type_prorata text, p_montat_initial numeric )
returns numeric( 10, 2 ) AS 
$$
	declare 
		nb_jours_mois int = ( select lire_dernier_jour_du_mois( p_date ) );
		nb_jours int;
		p_montat_prorata numeric( 10, 2 );
	BEGIN
		raise notice 'FONCTION : calculer_prorata';

		nb_jours = calcul_nb_jours_prorata( p_date, p_type_prorata );

		raise notice 'p_date : %, p_type_prorata : %, p_montat_initial : %, nb_jours : %', p_date date, p_type_prorata text, p_montat_initial, nb_jours;

		p_montat_prorata = ( p_montat_initial / nb_jours_mois ) * nb_jours ;
		
		return p_montat_prorata ;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER strict IMMUTABLE;
COMMENT ON FUNCTION calculer_prorata IS 'HELPER FUNCTION. Calcule le prorata à appliquer au loyer Utile à l''arrivée et à la sortie du locataire.';
select calculer_prorata( '2026-09-1','S', 385.00 );


DROP procedure IF EXISTS location_mettre_a_jour_periode_dues ( int ) CASCADE;
CREATE OR REPLACE procedure location_mettre_a_jour_periode_dues ( p_id_location int )
AS $$
	#variable_conflict use_variable
	declare 
		v_periode_fin domain_periode_loyer;
	BEGIN
		raise notice 'PROCEDURE : location_mettre_a_jour_periode_dues';
		v_periode_fin = ( select extraire_periode_from_date( coalesce( date_liberation_paiement, upper( periode_occupation ) , current_date ) ) from location where id = p_id_location );
	
		raise notice 'v_periode_fin : %', v_periode_fin;

		update loyers_periodes_reference set est_periode_due = true
			where fk_location = p_id_location and  periode <= v_periode_fin;

	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER;
COMMENT ON procedure location_mettre_a_jour_periode_dues  IS E'HELPER FUNCTION. Meca 1 : Mets à  jour les periodes dues, et les periodes en impayé ds la table loyers_periodes_reference ). \n
	Un autre MECA existe via pg_durable ( cron schedule )';
call location_mettre_a_jour_periode_dues ( 26 );


DROP function IF EXISTS location_impaye_est_en_cours ( int, boolean ) CASCADE;
CREATE OR REPLACE function location_impaye_est_en_cours ( p_id_location int )
returns boolean
AS $$
	declare 
		v_loyer_recus numeric( 10, 2 );
		v_loyer_attendus numeric( 10, 2 );
		v_nb_impaye int = 0;
	BEGIN
		raise notice 'FONCTION : location_rechercher_impaye';

		raise notice 'MAJ DES PERIODES DUES ...';

		v_nb_impaye = ( select count( id ) from impaye where fk_location = p_id_location and est_impaye_cloture = false );
		raise notice 'v_nb_impaye  : %', v_nb_impaye ;

		if v_nb_impaye = 1 then
			return true;
		elsif v_nb_impaye = 0 then
			return false;
		elsif v_nb_impaye > 1 then
			raise exception E'[ ERROR ] : % impayés en cours pour la location : %. \n
				A tout moment, un seul impaye actif est possible par location \n
				Action Administrateur Requise.', v_nb_impaye, p_id_location;
		end if;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER;
COMMENT ON function location_impaye_est_en_cours IS E'HELPER FUNCTION. Recherche si un impayé est en cours.';
select location_impaye_est_en_cours ( 9 );


DROP function IF EXISTS location_date_debut_impaye( int ) CASCADE;
CREATE OR REPLACE function location_date_debut_impaye( p_id_location int )
returns date
AS $$
	declare 
		v_date_dernier_impaye date  = ( select ts_date_fin from impaye where fk_location = p_id_location and not est_impaye_cloture );
	BEGIN
		raise notice 'FONCTION : location_date_debut_impaye';

		if found and v_date_dernier_impaye is not null then
			raise notice 'impaye trouvé pour la location : %', p_id_location;

			return ( 
				select min( ts_date_debut ) from loyers_periodes_reference 
				where
					fk_location = p_id_location 
				and 
					periode > to_char( v_date_dernier_impaye, 'YYYY_MM' )
				and
					est_periode_en_impaye = true
			);
		else
			raise notice 'aucun impaye trouvé pour la location : %', p_id_location;

			return ( 
				select min( ts_date_debut ) from loyers_periodes_reference 
				where 
					fk_location = p_id_location 
				and 
					est_periode_en_impaye = true 
			);   
		end if;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security definer strict volatile;
COMMENT ON function location_date_debut_impaye IS E'HELPER FUNCTION. Recherche la date du dernier impaye.';
select location_date_debut_impaye ( 33 );


DROP function IF EXISTS location_creer_ou_actualiser_impaye( int ) CASCADE;
CREATE OR REPLACE function location_creer_ou_actualiser_impaye ( p_id_location int )
returns int
AS $$
	#variable_conflict use_variable

	declare 
		loyer_recus numeric( 10, 2 );
		loyer_attendus numeric( 10, 2 );
		en_cours_impaye numeric( 10, 2 );
		impaye_en_cours_max numeric( 10, 2 );
		id_impaye_en_cours int = null;
		date_debut_impaye date = ( select location_date_debut_impaye( p_id_location ) );
	BEGIN
		raise notice 'FONCTION : location_creer_ou_actualiser_impaye';

		-- données eventuelles sur l'impayé en cours
		select id, montant_cumule_maximal  
		into id_impaye_en_cours, impaye_en_cours_max 
		from impaye 
		where fk_location = p_id_location and not est_impaye_cloture;
 
		-- recherche du delta de paiement sur la table des loyers periodes de reference
		select 
			sum( loyer_complet ) as somme_loyers_theoriques_attendus, 
			coalesce( sum( loyer_complet_recu ), 0.00 ) as somme_loyers_reels_recu,
			sum( loyer_complet ) - coalesce( sum( loyer_complet_recu ), 0.00 ) as encours_impaye
			into loyer_attendus, loyer_recus, en_cours_impaye
		from loyers_periodes_reference 
		where est_periode_en_impaye = true and fk_location = p_id_location
		group by fk_location;
	
		raise notice 'id_impaye_en_cours : %, impaye_en_cours_max : %, en_cours_impaye  : %, loyer_recus : %, loyer_attendus  : %', id_impaye_en_cours, impaye_en_cours_max, en_cours_impaye , loyer_recus, loyer_attendus ;

		if loyer_recus != loyer_attendus then
			raise notice 'loyer_recus != loyer_attendus';

			if id_impaye_en_cours is not null then
				raise notice 'impayé existe';

				if loyer_attendus >= impaye_en_cours_max then
					raise notice 'loyer_attendus >= impaye_en_cours_max : maj montant_cumule_maximal';
					update impaye set montant_cumule_maximal = loyer_attendus,
						montant_restant_du = en_cours_impaye 
						where id = id_impaye_en_cours;
				else
					raise notice 'loyer_attendus < impaye_en_cours_max : maj montant_restant_du ';
					update impaye set montant_restant_du = en_cours_impaye where id = id_impaye_en_cours;
				end if;

			else
				raise notice 'impayé inexistant. creation impayé';

				insert into impaye ( fk_location, montant_cumule_maximal, montant_restant_du, ts_date_debut ) values 
				( p_id_location, en_cours_impaye, en_cours_impaye, date_debut_impaye ) 
				returning id into id_impaye_en_cours;
			end if;
	
		else 
			raise notice 'v_loyer_attendus = 0 : maj montant_restant_du ( à 0 ) et cloture impaye';

			if id_impaye_en_cours is not null then
				raise notice 'impayé existe ... maj ...';
	
				update impaye set 
					montant_restant_du = 0, 
					est_impaye_cloture = true,
					ts_date_fin = current_date
				where id = id_impaye_en_cours;

			else
				raise notice 'impayé inexistant. NOOP';

				id_impaye_en_cours = null;
			end if;

		end if;

	return id_impaye_en_cours;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security definer strict volatile;
COMMENT ON function location_creer_ou_actualiser_impaye IS E'HELPER FUNCTION. Creéation ou maj d''un impayé, en comparant la somme des periodes dues et le monatnt total des loyers recus.';
select location_creer_ou_actualiser_impaye ( 9 );

