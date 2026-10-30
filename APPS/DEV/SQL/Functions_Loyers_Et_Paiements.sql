/* FUNCTIONS :
 * 		location_actualiser_paiement_defaut
 * 		location_gerer_paiement_defaut
 * 		location_paiement_defaut_est_en_cours
 * 		location_date_debut_paiement_defaut
 * 		location_mettre_a_jour_periode_dues
 * 		calcul_nb_jours_prorata
 * 		calculer_prorata
 * 		location_consommer_reserve_disponible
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
		v_montant_caution_deja_percu numeric( 10, 2 ) = ( select coalesce( sum( montant_percu ), 0 ) from caution_percues where fk_location = new.fk_location and direction = 'IN' );
		v_montant_caution numeric( 10, 2 ) = ( select montant_caution from location where id = new.fk_location );
		v_montant_caution_restant_du numeric( 10, 2 ) = ( select v_montant_caution - v_montant_caution_deja_percu );
		v_est_caution_percue boolean;
		v_avance_disponible numeric( 10, 2 );
		v_id_reservation int;
		v_montant_reservation numeric( 10,2 );
		v_montant_reel_percu numeric( 10,2 ) = null;
		v_est_reintegree boolean;
		v_note text;
	begin
		raise notice 'T_FONCTION : f_bef_ins_caution_percues';
		raise notice '[ NEW ] : %', jsonb_pretty( to_jsonb( NEW ) );

		if NEW.direction = 'IN' then

			raise notice E'\t [ VARS ] : montant_caution_attendu  : % \n
				montant_caution_deja_percu : % \n
				montant_caution_restant_du : %', v_montant_caution, v_montant_caution_deja_percu, v_montant_caution_restant_du;
	
			raise notice E'\t [ SELECT ] d, montant_percu, est_reintegree from reservation_percues ...';
			select id, montant_percu, est_reintegree from reservation_percues 
			into v_id_reservation, v_montant_reservation, v_est_reintegree
			where id = ( 
				select fk_reservation from location where id = NEW.fk_location 
			);

			v_est_caution_percue = ( select est_caution_percue from location where id = NEW.fk_location );
			raise notice E'\t [ VARS ] ... v_id_reservation : % \n
				v_montant_reservation : % \n
				v_est_reintegree : % \n
				v_est_caution_percue : %', v_id_reservation, v_montant_reservation, v_est_reintegree, v_est_caution_percue;
	
			raise notice '[ IF ] reservation existe et est à reintegrer';
			if v_id_reservation is not null and not v_est_reintegree then
				raise notice E'\t [ INFO ] premiere periode. Reservation trouvée...';
	
				raise notice E'\t [ UPDATE ] reservation_percues ...';
				update reservation_percues set est_reintegree = true where id = v_id_reservation;
	
				raise notice E'\t [ UPDATE ] NEW ...';
				NEW.fk_reservation = v_id_reservation;
				NEW.montant_reel_percu = NEW.montant_percu - v_montant_reservation;
				NEW.note = v_montant_reservation || ' € déduit du 1er versement de caution ( montant initial : ' || v_montant_caution || ' € )';
			end if;
	
			if not v_est_caution_percue then 
				if new.montant_percu = v_montant_caution_restant_du then
					raise notice E'\t new.montant_percu = montant_caution_restant_du';
		
					update location set est_caution_percue = true where id = new.fk_location;
				elsif new.montant_percu > v_montant_caution_restant_du then
					raise notice E'\t new.montant_percu > montant_caution_restant_du';
					SET CONSTRAINTS c_fk_caution_percue DEFERRED;
		
					v_avance_disponible  = new.montant_percu - v_montant_caution_restant_du;
		
					raise notice E'\t [ VAR ] avance_disponible  : %', v_avance_disponible;
					raise notice E'\t new.montant_percu > montant_caution_restant_du';
					raise notice E'\t MAJ location : est_caution_percue = true, reserve_disponible = reserve_disponible + avance_disponible';
		 			raise notice E'\t MAJ map_paiement_percu_and_affectation : avance_tresorerie_rendue_disponible = avance_disponible';
				
					update location set est_caution_percue = true,
						reserve_disponible = reserve_disponible + v_avance_disponible 
					where id = new.fk_location;
		
					insert into map_paiement_percu_and_affectation ( fk_caution_percue, avance_tresorerie_rendue_disponible ) values ( new.id, v_avance_disponible );  
				else
					raise notice E'\t [ NOOP ] new.montant_percu < montant_caution_restant_du. En attente du solde de la caution';
				end if; 
			end if; 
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
		raise notice E'\t [ VARS ] : nb_versement  : %', nb_versement;

		if NEW.direction = 'IN' then
			update location set caution_nb_versement_reel = nb_versement where id = new.fk_location;
		end if;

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

		raise notice E'\t [ INFO ] Mise à jour des marquers ds loyer_periode_reference ( periode_dues ).'; -- , periode_paiement_defaut
		call location_mettre_a_jour_periode_dues ( new.fk_location, new.ts_date_rcp );

		return new;
	end
$$ language plpgsql set search_path to primmo security definer strict; 


drop trigger IF EXISTS t_10_bef_ins_loyers_percus ON loyers_percus;
create or replace trigger t_10_bef_ins_loyers_percus 
before insert on loyers_percus
for each row execute function f_bef_ins_loyers_percus();
comment on trigger t_10_bef_ins_loyers_percus ON loyers_percus is E'TRIGGER. 1 : maj periode dues et/ou en paiement_defauts. 2 :  : creer / actualiser paiement_defaut.';
--
drop function IF EXISTS f_aft_ins_loyers_percus;
create or replace function f_aft_ins_loyers_percus()
returns trigger
as $$
	declare
		v_periode_rcp periode_locative = extraire_periode_from_date( NEW.ts_date_rcp );
		v_somme_disponible numeric( 10, 2 ) = new.montant_percu;
		v_loyer_complet numeric( 10,2 );
		v_loyer_hc numeric( 10,2 ) = 0;
		v_loyer_charges numeric( 10,2 ) = 0;
		v_loyer_complet_recu numeric( 10,2 ) = 0;
		v_somme_affecte numeric( 10, 2 );
		v_nouveau_loyer_complet_recu numeric( 10,2 );
		v_nom_locataire text;
		v_date_fin_bail date;
		v_id_paiement_defaut int;
		v_paiement_defaut_solde numeric( 10, 2 );
		v_nb_jours_consommes int;
		v_id_periode_ref int;
		v_periode_numero int;
		v_periode periode_locative;
		v_pourcentage_periode numeric;
		v_est_periode_reglee boolean = false;
		v_periode_solde numeric( 10,2 );
		v_est_prorata boolean = false;
		v_est_caution_percue boolean;
		v_caution_initiale numeric( 10, 2 );
		v_caution_solde numeric( 10, 2 );
		v_id_caution_percue numeric( 10, 2 );
		v_caution_nb_paiements int;
		v_id_reservation int;
		v_reservation_est_a_reintegrer numeric( 10, 2 );
		v_reservation_montant numeric( 10, 2 );
		v_paiement_terme type_paiement_terme = ( select paiement_terme from location where id = new.fk_location );
	begin	
		SET  CONSTRAINTS ALL DEFERRED;

		raise notice '[ T_FONCTION ] : f_aft_ins_loyers_percus';
		raise notice E'\t  NEW : %', to_jsonb( NEW ); 

		if v_somme_disponible = 0 then
			raise exception E'\t [ ERROR ] MONTANT PERCU = 0. Somme non acceptée en paiement.';
		end if;

		-- selection des données de travail
		-- 2.1 : selection des infos de location
		select 
			upper( l.periode_occupation ) as date_fin_bail,
			concat_ws( ' ', p.nom, p.prenom ),
			l.est_caution_percue,
			l.montant_caution,
			l.montant_caution - 
				( select coalesce( sum( cp.montant_percu ), 0 ) from caution_percues cp where direction = 'IN' and fk_location = l.id ) as montant_caution_restant_du,
			l.caution_nb_versement_initial,
			l.paiement_terme 
			-- i.id as id_paiement_defaut,
			-- i.montant_restant_du as paiement_defaut_montant_restant_du  
		into v_date_fin_bail, v_nom_locataire, v_est_caution_percue, v_caution_initiale, v_caution_solde, v_caution_nb_paiements, v_paiement_terme 
		from location l
		inner join personas p on p.id = l.fk_personas
		where l.id = new.fk_location;
		-- , v_id_paiement_defaut, v_paiement_defaut_solde
		-- ( i.est_defaut_cloture is false or i.est_defaut_cloture is null ) 
		-- left outer join paiement_defaut i on i.fk_location = l.id 

		raise notice E'\t [ INFO ] LOCATAIRE : \n
			nom_locataire : % \n
			v_est_caution_percue : % \n
			v_caution_initiale : % \n
			v_caution_solde : % \n
			v_date_fin_bail : % \n
			id_paiement_defaut : % \n
			 v_paiement_terme : %', v_nom_locataire, v_est_caution_percue, v_caution_initiale, v_caution_solde, v_date_fin_bail, v_id_paiement_defaut, v_paiement_terme;

		-- gestion de la reservation
		-- info de reservation eventuelle
		select r.id, coalesce( r.montant_percu, 0 ) as montant_reservation
			into v_id_reservation, v_reservation_est_a_reintegrer
		from location l inner join reservation_percues r on l.fk_reservation = r.id 
		where l.id = new.fk_location and not r.est_reintegree;

		if v_reservation_est_a_reintegrer then
			raise notice E'\t [ VARS ] RESERVATION A DEDUIRE : v_reservation_est_a_reintegrer : %', v_reservation_est_a_reintegrer;
			v_somme_disponible = v_somme_disponible + v_reservation_montant; -- on réintègre le montant percu pour la reservation ds le disponible

			update reservation_percues set est_reintegree = true where id = v_id_reservation;
			insert into map_paiement_percu_and_affectation ( fk_loyers_percus, fk_reservation_reintegree, montant_affecte ) values 
			( new.id, v_id_reservation, v_reservation_montant );

		else
			raise notice E'\t [ INFO ] PAS DE RESERVATION A DEDUIRE'; 
		end if;


		-- tant qu'une somme est disponible on essaye de l'affecter
		raise notice E'\t [ LOOP START ] PAIEMENT. v_somme_disponible : %', v_somme_disponible;
		<< paiement_affectation >>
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
				raise notice E'\t [ LOOP END ] Toutes les périodes dues sont réglées';
				exit paiement_affectation;
			end if; 

			-- permet de gerer les paiements hors periode et d'eviter un defaut fantôme du à la politique 'stack first' de reception des paiements de loyer
			if v_periode <> v_periode_rcp then
				call location_gerer_paiement_defaut( NEW.fk_location, NEW.ts_date_rcp );
			end if;

			v_periode_solde = v_loyer_complet - v_loyer_complet_recu;

			raise notice E'\t [ VARS ] : v_id_periode_ref : %, v_periode_numero : %, v_periode : %, v_periode_solde : %, v_loyer_complet : %, v_loyer_hc : %, v_loyer_charges : %, v_loyer_complet_recu : %', 
			v_id_periode_ref, v_periode_numero, v_periode, v_periode_solde, v_loyer_complet, v_loyer_hc, v_loyer_charges, v_loyer_complet_recu;

			-- 1 - gestion du loyer
			if v_somme_disponible >= v_periode_solde then 
				raise notice E'\t [ INFO ] v_somme_disponible >= v_periode_solde - NOOP ( les montants recus correspondent à minima aux montants attendus )';
	
				v_nouveau_loyer_complet_recu = v_periode_solde + v_loyer_complet_recu;
				
				v_somme_disponible = v_somme_disponible - v_periode_solde;
				v_somme_affecte = v_periode_solde;
				v_est_periode_reglee = true;

			else 
				raise notice E'\t [ INFO ] v_somme_disponible < v_periode_solde';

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


			raise notice E'\t [ INFO ] PERIODE EN COURS. montant_loyer_total : %, v_loyer_hc : %, montant_charge : %, montant_loyer_total_attendu : %,  v_somme_affecte  : %',   
			v_loyer_complet, v_loyer_hc, v_loyer_charges, v_periode_solde, v_somme_affecte;

			raise notice E'\t [ INFO ] PAIEMNT -> v_somme_disponible : %, v_somme_disponible : %', v_somme_disponible, v_somme_disponible;

			update loyers_periodes_reference set
				fk_paiement_defaut = v_id_paiement_defaut,  
				loyer_complet_recu = v_nouveau_loyer_complet_recu,
				loyer_hc_recu = v_loyer_hc,
				loyer_charges_recu = v_loyer_charges,
				est_periode_reglee = v_est_periode_reglee
			where id = v_id_periode_ref;
		
			v_pourcentage_periode = ( v_somme_affecte::numeric / v_loyer_complet::numeric )::numeric( 10, 2 ) * 100; 
			raise notice E'\t [ INFO ] insertion ds map_paiement_percu_and_affectation';
			raise notice E'\t [ VARS ]  periode : %, pourcentage_periode : %', v_periode, v_pourcentage_periode;
 
			insert into map_paiement_percu_and_affectation ( fk_loyers_percus, fk_loyers_periodes_reference, montant_affecte, pourcentage_periode  ) values 
			( new.id, v_id_periode_ref, v_somme_affecte, v_pourcentage_periode );

			raise notice E'\t [ INFO ] v_somme_disponible  : %', v_somme_disponible ;

			-- 2 - gestion de la reservation ( a soustraire 1 fois du montant attendu )
			-- meme si cela est géré hors SI, le montant de la reservation est bien à déduire des sommes attendues
			-- a priori reservation et caution sont des éléments financiers pris en compte au début du bail ( sur les premiers mois ) 
			-- avec ce mode de gestion, la reservation est considérée comme une avance de caution
			if v_somme_disponible > 0 AND v_caution_solde > 0 then
				raise notice E'\t [ INFO ] Caution a encaisse. Reste du : %', v_caution_solde; 
				
				-- gestion de la caution
				if v_somme_disponible >= v_caution_solde then
					v_somme_affecte = v_caution_solde;
					v_somme_disponible = v_somme_disponible - v_somme_affecte;
				else
					v_somme_affecte = v_somme_disponible; 
					 v_somme_disponible = 0;
				end if;
	
				insert into caution_percues ( montant_percu, fk_location ) values ( v_somme_affecte, new.fk_location ) returning id into v_id_caution_percue;
				insert into map_paiement_percu_and_affectation ( fk_caution_percue, fk_loyers_percus, montant_affecte ) values 
					( v_id_caution_percue, new.id, v_somme_affecte );
	
			end if;

			v_est_periode_reglee = false; -- reinit !
			raise notice E'\t [ VARS ] v_somme_disponible  : %. \n ---' , v_somme_disponible;

		end loop;
		raise notice E'\t [ LOOP END ] << paiement_affectation >>';
		raise notice E'\t[ VARS ] v_somme_disponible  : %' , v_somme_disponible;



		raise notice E'[ INFO ] Recherche si trop percu pour alimenter l''avance de trésorerie';
		if v_somme_disponible > 0 OR v_id_periode_ref is null then
			raise notice E'\t [ INFO ] SURPAIEMENT détecté. Reste v_somme_disponible : %.', v_somme_disponible;
			raise notice E'\t [ INFO ] Imputation du reste du paiement sur la réserve disponible ( locataire : %, montant : % ).', v_nom_locataire, v_somme_disponible;

			update location set reserve_disponible = reserve_disponible + v_somme_disponible   
			where id = new.fk_location;

			insert into map_paiement_percu_and_affectation ( fk_loyers_percus, avance_tresorerie_rendue_disponible ) values 
			( new.id, v_somme_disponible );			
		else
			raise notice E'\t [ INFO ] NOOP - Pas d''avance de trésorerie';
		end if;
	
		raise notice E'\t [ INFO ]  Mise à jour des impayés ( maj ou creation )';
				
		return new;
	end
$$ language plpgsql set search_path to primmo set plpgsql.extra_warnings to 'all' SET plpgsql.extra_errors = 'all' security definer strict;
comment on function f_aft_ins_loyers_percus is 'T_FUNCTION. Gere les surpaiement, le paiement de la caution et la gestion des avances de tresorerie';


drop trigger IF EXISTS t_10_aft_ins_loyers_percus ON loyers_percus;
create or replace trigger t_10_aft_ins_loyers_percus 
after insert on loyers_percus
for each row execute function f_aft_ins_loyers_percus();
comment on trigger t_10_aft_ins_loyers_percus ON loyers_percus is E'TRIGGER. 1er sur loyers percus. PLusieurs objectifs : 
	0 - maj des periodes dues dans la table loyers_periodes_reference. \n
	1 - si loyer partiel création d''un impayé. \n';


drop function IF EXISTS f_ins_loyers_percus_gerer_reserve_disponible cascade;
create or replace function f_ins_loyers_percus_gerer_reserve_disponible()
returns trigger
as $$
	declare
	begin
		raise notice '[ T_FONCTION ] : f_ins_loyers_percus_gerer_reserve_disponible';
		
		raise notice '[ CALL ] : location_consommer_reserve_disponible';
		perform location_consommer_reserve_disponible( new.fk_location );
		
		return new;
	end
$$ language plpgsql set search_path to primmo set plpgsql.extra_warnings to 'all' SET plpgsql.extra_errors = 'all' security definer strict;

drop trigger IF EXISTS t_20_aft_ins_loyers_percus ON loyers_percus;
create or replace trigger t_20_aft_ins_loyers_percus 
after insert on loyers_percus
for each row execute function f_ins_loyers_percus_gerer_reserve_disponible();
comment on trigger t_20_aft_ins_loyers_percus ON loyers_percus is E'AFT_TRIGGER. 2nd sur loyers_percu : Gère la consommation potel=ntielle de reserve avant la gestion des defaut de paiement';


drop function IF EXISTS f_ins_loyers_percus_gerer_paiement_defaut cascade;
create or replace function f_ins_loyers_percus_gerer_paiement_defaut()
returns trigger
as $$
	declare
		v_periode_rcp periode_locative = extraire_periode_from_date( NEW.ts_date_rcp );
		v_date_debut_bail date; 
		v_date_fin_bail date;
		v_periode_debut_bail periode_locative;
		v_periode_fin_bail periode_locative;
		v_paiement_defaut_jour_demarrage text = ( select value from compte_parametres where label = 'paiement_defaut_jour_demarrage' );
		v_type_terme_paiement text = ( select value from compte_parametres where label = 'type_terme_paiement' );
		v_defaut_actif_existe boolean = false;
		v_defaut_est_cloturable boolean = false;
		v_range_paiement_defaut daterange = daterange( 
			to_date( concat( to_char( NEW.ts_date_rcp, 'YYYY-MM-' ), v_paiement_defaut_jour_demarrage ), 'YYYY-MM-DD' ),
			to_date( concat( to_char( NEW.ts_date_rcp, 'YYYY-MM-' ), lire_dernier_jour_du_mois( NEW.ts_date_rcp ) ), 'YYYY-MM-DD' ), 
			'[]'
		);
		v_defaut_periode_cloture periode_locative = null;
		v_defaut_periode_debut periode_locative;
		v_id_paiement_defaut_en_cours int;
		v_paiement_defaut_encours_max numeric( 10, 2 );
		v_debut_periode_a_solder periode_locative;
		v_fin_periode_a_solder periode_locative;
		v_debut_periodes_maj periode_locative;
		v_delta_before numeric( 10, 2 );
		v_delta_max numeric( 10, 2 );
		v_somme_loyers_attendus numeric( 10, 2 );
		v_somme_loyers_recus  numeric( 10, 2 );
		v_paiement_terme type_paiement_terme = ( select paiement_terme from location where id = new.fk_location );
		v_surpaiement numeric( 10, 2 );
		v_pourcentage_periode numeric( 10, 2 );
	begin
		SET  CONSTRAINTS ALL DEFERRED;

		-- [ TODO ] PAiement ECHUY / A ECHOIR
		raise notice 'T_FONCTION : f_ins_loyers_percus_gerer_paiement_defaut'; 
		raise notice E'\t [ WHEN ] : %, [ OP ] : %', TG_WHEN, TG_OP;
		raise notice E'\t [ NEW ] : %', to_jsonb( new );

		select lower( periode_occupation ), upper( periode_occupation )
		into v_date_debut_bail, v_date_fin_bail 
		from location 
		where id = NEW.fk_location;

		v_periode_debut_bail = extraire_periode_from_date( v_date_debut_bail );
		v_periode_fin_bail = extraire_periode_from_date( v_date_fin_bail );

		raise notice E'\t [ VARS ] v_range_paiement_defaut : %', v_range_paiement_defaut;

		raise notice E'\t [ SELECT ] Recherche de defaut de paiement et informations liées';
		select id, ts_periode_debut, montant_cumule_maximal
		into v_id_paiement_defaut_en_cours, v_defaut_periode_debut, v_paiement_defaut_encours_max
		from paiement_defaut 
		where 
			not est_cloture
		and
			fk_location = NEW.fk_location;

		if found then	
			v_defaut_actif_existe = true;
		end if;
		raise notice E'\t [ VARS ] v_defaut_actif_existe : %, v_id_paiement_defaut_en_cours : %, v_paiement_defaut_encours_max : %', v_defaut_actif_existe, v_id_paiement_defaut_en_cours, v_paiement_defaut_encours_max; 

		case 
			when v_paiement_terme = 'ECHOIR' then
				raise notice E'\t [ INFO ] v_paiement_terme = ECHOIR'; 
				v_fin_periode_a_solder = v_periode_rcp;

			when v_paiement_terme = 'ECHU' then
				raise notice E'\t [ INFO ] v_paiement_terme = ECHU';
				v_fin_periode_a_solder = v_periode_rcp - 1;

			else
				null;
		end case;
		raise notice E'\t [ VARS ] v_fin_periode_a_solder : %', v_fin_periode_a_solder;

		raise notice E'\t [ VARS ] v_defaut_actif_existe : %, v_id_paiement_defaut_en_cours : %, v_paiement_defaut_encours_max : %', v_defaut_actif_existe, v_id_paiement_defaut_en_cours, v_paiement_defaut_encours_max;

		raise notice E'\t [ SELECT ] Recherche de debut_periode_a_solder';
		raise notice E'\t [ VARS ] v_fin_periode_a_solder : %, fk_location : %', v_fin_periode_a_solder, NEW.fk_location;
		select periode into v_debut_periode_a_solder
		from loyers_periodes_reference
		where 
			(
				( loyer_complet_recu is not null and loyer_complet_recu <> loyer_complet ) 
				OR
				 loyer_complet_recu is null
			)
		and
			periode <= v_fin_periode_a_solder
		and
			fk_location = NEW.fk_location
		order by id asc limit 1;

		v_debut_periode_a_solder = coalesce( v_debut_periode_a_solder, v_fin_periode_a_solder );
		raise notice E'\t [ VARS ] v_debut_periode_a_solder : %, FOUND : %', v_debut_periode_a_solder, FOUND;

		raise notice E'\t [ SELECT ] delta loyers attendus - ( loyers recu + new.montant_percu )';
		select * from donnees_loyer( NEW.fk_location, v_debut_periode_a_solder, v_fin_periode_a_solder )
		into v_somme_loyers_attendus, v_somme_loyers_recus, v_delta_before;

		raise notice E'\t [ VARS ]  v_somme_loyers_attendus : %, v_somme_loyers_recus : %, v_delta_before : %',  v_somme_loyers_attendus, v_somme_loyers_recus, v_delta_before;

		if ( NEW.ts_date_rcp > v_date_fin_bail ) AND ( v_somme_loyers_attendus IS NOT DISTINCT FROM v_somme_loyers_recus ) then
			raise notice E'\t [ LOGICAL ERROR ] Le paiement des loyers est à jour. Aucun paiement attendu'; 
			return new;
		end if;

			-- [ !! ] block crée pour isoler le snipppet a suivre et surtout pouvoir en sortir
			raise notice E'\t [ CODE BLOCK 	<< gestion_defaut >>';
			<< gestion_defaut >>
			begin
				IF ( NEW.ts_date_rcp <@ v_range_paiement_defaut )
					OR ( v_date_debut_bail <@ v_range_paiement_defaut ) 
					OR ( v_debut_periode_a_solder <> v_periode_rcp ) 
					OR ( v_delta_before = 0 AND v_defaut_actif_existe ) then

					if  ( v_date_debut_bail <@ v_range_paiement_defaut ) AND NOT v_defaut_actif_existe AND ( v_delta_before = 0 ) then
						raise notice E'\t [ EDGE CASE ] date_debut_bail IN defaut, pas de defaut en cours et delta = 0 ( pas de defaut si le defaut est de nature temporelle.'; 
						exit gestion_defaut;
					end if;

					raise notice E'\t [ IF ] v_delta_before ?';
					if v_delta_before = 0 then
						raise notice E'\t\t [ INFO ] OK. Defaut cloturable.';

						v_defaut_est_cloturable = true;
						v_defaut_periode_cloture = v_fin_periode_a_solder;

					else
						raise notice E'\t\t [ INFO ] KO. Defaut non cloturable';
					end if;

					-- GESTION DEFAUT
					if not v_defaut_actif_existe then

						raise notice E'\t [ INSERT ] Defaut paiement ...';
						insert into paiement_defaut  ( fk_location, montant_cumule_maximal, montant_restant_du, ts_periode_debut, est_cloture, ts_periode_fin ) values 
						( NEW.fk_location, v_somme_loyers_attendus, v_delta_before, v_debut_periode_a_solder, v_defaut_est_cloturable, v_defaut_periode_cloture ) 
						returning id into v_id_paiement_defaut_en_cours;
						raise notice E'\t [ VARS ] v_id_paiement_defaut_en_cours : %', v_id_paiement_defaut_en_cours;						

						v_debut_periodes_maj = v_debut_periode_a_solder;

					else
				
						v_delta_max = greatest( v_paiement_defaut_encours_max, v_delta_before );

						raise notice E'\t [ VARS ] : \n
							\t\t v_delta_max : % \n
							\t\t v_delta_before : %', v_delta_max, v_delta_before;

						raise notice E'\t [ UPDATE ] Defaut paiement ( % )', v_id_paiement_defaut_en_cours;
						update paiement_defaut set 
							montant_cumule_maximal = v_delta_max, 
							montant_restant_du = v_delta_before,
							ts_periode_fin = v_defaut_periode_cloture,
							est_cloture = v_defaut_est_cloturable 
						where id = v_id_paiement_defaut_en_cours;
						raise notice E'\t [ VARS ] v_id_paiement_defaut_en_cours : %', v_id_paiement_defaut_en_cours;

						v_debut_periodes_maj = v_defaut_periode_debut;
					end if;

					raise notice E'\t [ UPDATE ] Defaut loyers_periodes_reference ...';
					update loyers_periodes_reference set est_periode_en_paiement_defaut = true 
					where 
						periode BETWEEN v_debut_periodes_maj AND v_fin_periode_a_solder
					and
						fk_location = NEW.fk_location;
					raise notice E'\t [ OK ]'; 

				-- FIN GESTION
				end if;
			end gestion_defaut;
	
		return new;	
	end
$$ language plpgsql set search_path to primmo set plpgsql.extra_warnings to 'all' SET plpgsql.extra_errors = 'all' security definer strict;
comment on function f_ins_loyers_percus_gerer_paiement_defaut is 'T_FUNCTION. Gere les defaut de paiement.';

drop trigger IF EXISTS t_30_aft_ins_loyers_percus ON loyers_percus;
create or replace trigger t_30_aft_ins_loyers_percus 
after insert on loyers_percus
for each row execute function f_ins_loyers_percus_gerer_paiement_defaut();
comment on trigger t_30_aft_ins_loyers_percus ON loyers_percus is E'AFT_TRIGGER. 3eme sur loyers_percu : Gère la création / maj des defauts de paiement';

/*
drop trigger IF EXISTS t_40_bef_ins_loyers_percus ON loyers_percus;
create or replace trigger t_40_bef_ins_loyers_percus 
before insert on loyers_percus
for each row execute function f_ins_loyers_percus_gerer_paiement_defaut();
comment on trigger t_40_bef_ins_loyers_percus ON loyers_percus is E'BEF_TRIGGER. 3eme sur loyers_percu : Gère la création / maj des defauts de paiement';
*/
--
-- LOYERS PERIODES REFERENCE
-- 
/*
DROP FUNCTION IF EXISTS f_aft_upd_loyers_periodes_reference( ) CASCADE;
CREATE OR REPLACE FUNCTION f_aft_upd_loyers_periodes_reference( )
returns trigger 
AS $$ 
	declare
		v_montant_reserve_tresorerie numeric( 10, 2 ) = ( select reserve_disponible from location where id = new.fk_location );
		v_tresorerie_imputee numeric( 10, 2 );
		v_pourcentage_periode numeric( 10, 2 );
	BEGIN
		raise notice 'T_FONCTION : f_bef_upd_loyers_periodes_reference'; 
		raise notice 'recherche avance de trésorerie' using
			DETAIL = concat_ws( ' ', 'v_montant_reserve_tresorerie', v_montant_reserve_tresorerie ),
			HINT = '-';

		return new;
	end 
$$ language plpgsql set search_path to primmo security definer strict;
drop trigger IF EXISTS t_aft_upd_loyers_periodes_reference ON loyers_periodes_reference;
create or replace trigger t_aft_upd_loyers_periodes_reference
after update of est_periode_due, est_periode_en_paiement_defaut on loyers_periodes_reference
for each row 
	when ( new.est_periode_due is distinct from old.est_periode_due or new.est_periode_en_paiement_defaut is distinct from old.est_periode_en_paiement_defaut )
execute function f_aft_upd_loyers_periodes_reference();
comment on trigger t_aft_upd_loyers_periodes_reference ON loyers_periodes_reference is E'TRIGGER. Lorsqqu''une période de reference est maj, on cherche à savoir si de la trésorerie est disponible. \n
	SI OUI : On essaye de régler le loyer avec. \n
	SI NON : NOOP';
*/

---
--- FUNCIONS
---
DROP FUNCTION IF EXISTS donnees_loyer( int, periode_locative, periode_locative ) CASCADE;
CREATE OR REPLACE FUNCTION donnees_loyer( p_id_location int , v_debut_periode_a_solder periode_locative, v_fin_periode_a_solder periode_locative )
returns table( loyers_attendus numeric( 10, 2 ), loyers_recu numeric( 10, 2 ), encours_paiement_defaut numeric( 10, 2 ) )
AS $$ 
		select 
			sum( loyer_complet ) as loyers_attendus, 
			coalesce( sum( loyer_complet_recu ), 0.00 ) as loyers_recu,
			( sum( loyer_complet ) - ( coalesce( sum( loyer_complet_recu ), 0.00 ) ) ) as encours_paiement_defaut
		from loyers_periodes_reference  
		where 
			periode BETWEEN v_debut_periode_a_solder AND v_fin_periode_a_solder 
		and
			fk_location = p_id_location
		group by fk_location;
$$ LANGUAGE sql SET search_path TO primmo security DEFINER strict IMMUTABLE;
COMMENT ON FUNCTION donnees_loyer IS E'HELPER FUNCTION. Renvoi la somme des loyers_attendus, la somme des loers recu, et le delta entre ces 2 valeurs.';
select * from donnees_loyer( 33, '2026_04', '2026_06' );


DROP FUNCTION IF EXISTS calcul_nb_jours_prorata( date, text ) CASCADE;
CREATE OR REPLACE FUNCTION calcul_nb_jours_prorata( p_d date, p_type_prorata text, out p_nb_jours int )
AS $$ 
	BEGIN
		raise debug 'FUNCTION : calcul_nb_jours_prorata';
		raise debug '[ PARAMS ] type_prorata : %', p_type_prorata;
		case p_type_prorata 
			when 'E' then
				p_nb_jours = lire_dernier_jour_du_mois( p_d ) - extract( day from p_d ) + 1; 
			when 'S' then
				p_nb_jours = extract( day from p_d );
			else
				raise exception '[ STRANGE ] Type prorata inconnu ( % ). Ne devrait jamais arriver', p_type_prorata 	; 	
				null;
		end case;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER strict IMMUTABLE;
COMMENT ON FUNCTION calcul_nb_jours_prorata IS E'HELPER FUNCTION. Renvoi le nombre de jours ''consommés'' dans le mois. \n
	Utile pour les mois d''arrivée et de sortie. \n 
	Gère les cas spécifiques : Entrée le 01, sortie le 30 ou 31 ( dernier jour du mois ).';
select calcul_nb_jours_prorata( '2026-09-01', 'E' );


DROP FUNCTION IF EXISTS calculer_prorata( date, text, numeric ) CASCADE;
CREATE OR REPLACE FUNCTION calculer_prorata( p_date date, p_type_prorata text, p_montant_initial numeric )
returns numeric( 10, 2 ) AS 
$$
	declare 
		v_nb_jours_mois int = ( select lire_dernier_jour_du_mois( p_date ) );
		v_nb_jours int;
		v_montant_prorata numeric( 10, 2 );
		v_mode_prorata text = ( select value from compte_parametres where label = 'pro_rata_arrondi' )::prorata_mode_calcul;
	BEGIN
		raise notice 'FONCTION : calculer_prorata';

		v_nb_jours = calcul_nb_jours_prorata( p_date, p_type_prorata );

		raise notice E'\t [ VARS ] v_date : %, v_mode_prorata : %, v_type_prorata : %, p_montant_initial : %, nb_jours : %', p_date date, v_mode_prorata, p_type_prorata text, p_montant_initial, v_nb_jours;
		RAISE NOTICE E'\t [ INTROSPECT ] calcul = % ; montant = % ; jours_mois = % ; jours = %',
			(p_montant_initial / v_nb_jours_mois) * v_nb_jours,
			pg_typeof(p_montant_initial),
			pg_typeof(v_nb_jours_mois),
			pg_typeof(v_nb_jours);
		
		if lire_dernier_jour_du_mois( p_date ) = extract( day from p_date ) then
			v_montant_prorata = ( p_montant_initial / v_nb_jours_mois ) * v_nb_jours;
		else 
			case v_mode_prorata
				when 'lower' then
					raise notice E'\t [ INFO ] LOWER ...';
					v_montant_prorata =  floor( (  p_montant_initial / v_nb_jours_mois ) * v_nb_jours );
				when 'upper' then
					raise notice E'\t [ INFO ] UPPER ...';
					v_montant_prorata = ceil( ( p_montant_initial / v_nb_jours_mois ) * v_nb_jours );
				when 'none' then
					raise notice E'\t [ INFO ] NONE ...';
					v_montant_prorata = ( p_montant_initial / v_nb_jours_mois ) * v_nb_jours;
				else
					raise notice E'\t [ INFO ] INCONNU / ERREUR ...';
					raise exception 'NE DEVRAIT JAMAIS ARRIVER';
					null;
			end case;
		end if;

		return v_montant_prorata ;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER strict IMMUTABLE;
COMMENT ON FUNCTION calculer_prorata IS 'HELPER FUNCTION. Calcule le prorata à appliquer au loyer Utile à l''arrivée et à la sortie du locataire.';
-- select calculer_prorata( '2025-11-29','S', 470.00 );
-- select calculer_prorata( '2024-02-29', 'S', 350.00 );


DROP procedure IF EXISTS location_mettre_a_jour_periode_dues ( int ) CASCADE;
CREATE OR REPLACE procedure location_mettre_a_jour_periode_dues ( p_id_location int, p_date_arret date default current_date )
AS $$
	#variable_conflict use_variable
	declare 
		v_periode_fin periode_locative;
		v_paiement_terme type_paiement_terme = ( select paiement_terme from location where id = p_id_location );
		v_periode_arret periode_locative = extraire_periode_from_date( p_date_arret );
	BEGIN
		raise notice '[ PROCEDURE ] location_mettre_a_jour_periode_dues';

		v_periode_fin = ( select extraire_periode_from_date( coalesce( 
									date_liberation_paiement, 
									upper( periode_occupation ) 
								) ) 
							from location where id = p_id_location );
		
		raise notice E'\t [ IF ] v_periode_fin is null ( v_periode_fin non definie en fin de bail / libération de paiement )';
		if v_periode_fin is null then		
			raise notice E'\t\t [ IF START ] v_periode_fin is null'; 	
			raise notice E'\t\t [ CASE ] v_paiement_terme';		
			case
				when v_paiement_terme = 'ECHOIR' then

					raise notice E'\t\t [ ECHOIR ] '; 			
					v_periode_fin = v_periode_arret;

				when v_paiement_terme = 'ECHU' then

					raise notice E'\t\t [ ECHOIR ] ';
					v_periode_fin = v_periode_arret - 1;

				else
					null;
			end case;
			raise notice E'\t\t [ CASE END ]';
 
		end if;
		raise notice E'\t\t [ IF END ] '; 			

		raise notice 'v_periode_fin : %', v_periode_fin;
	
		raise notice E'\t\t [ UPDATE ] loyers_periodes_reference ';
		update loyers_periodes_reference set est_periode_due = true
			where fk_location = p_id_location and  periode <= v_periode_fin;

	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER;
COMMENT ON procedure location_mettre_a_jour_periode_dues  IS E'HELPER FUNCTION. Meca 1 : Mets à  jour les periodes dues, et les periodes en impayé ds la table loyers_periodes_reference ). \n
	Un autre MECA existe via pg_durable ( cron schedule )';
call location_mettre_a_jour_periode_dues ( 2 );


DROP procedure IF EXISTS location_actualiser_paiement_defaut ( int, date ) CASCADE;
CREATE OR REPLACE procedure location_actualiser_paiement_defaut ( p_id_location int, p_date_arret date default current_date )
AS $$
	declare
		v_jour_paiement_defaut text = ( select value from compte_parametres where label = 'paiement_defaut_jour_demarrage' );
		v_date_pour_paiement_defaut date = ( select to_date( to_char( p_date_arret, 'YYYY-MM-' ) || v_jour_paiement_defaut , 'YYYY-MM-DD' ) );
		v_paiement_defaut_range daterange = daterange( v_date_pour_paiement_defaut, 
			to_date( concat( to_char( p_date_arret, 'YYYY-MM-' ), lire_dernier_jour_du_mois( p_date_arret ) ), 'YYYY-MM-DD' ) 
		);
		v_periode periode_locative = extraire_periode_from_date( p_date_arret );
		v_somme_loyers_attendus numeric( 10, 2 );
		v_somme_loyers_recus  numeric( 10, 2 );
		v_delta  numeric( 10, 2 );
		v_defaut_actif_existe boolean = false;
		v_id_paiement_defaut_en_cours int;
		v_ts_periode_debut_defaut periode_locative; 
		v_paiement_defaut_encours_max numeric( 10, 2 );
		v_paiement_defaut_encours_actuel numeric( 10, 2 );
		v_paiement_terme type_paiement_terme = ( select paiement_terme from location where id = p_id_location );
		v_periode_debut_bail periode_locative = extraire_periode_from_date( ( select lower( periode_occupation ) from location where id = p_id_location ) ); 
		v_row_count int;
		v_ts_periode_debut_ultime periode_locative; 
		v_reserve_disponible numeric( 10, 2 );
	BEGIN
		raise notice 'PROCEDURE : location_actualiser_paiement_defaut';

		raise notice E'\t [ CASE ] Gestion du terme paiement ECHOIR / ECHU';
		raise notice E'\t [ VAR ] v_paiement_terme : %, v_paiement_defaut_range : %', v_paiement_terme, v_paiement_defaut_range;
		case
			when v_paiement_terme = 'ECHOIR' then
					if p_date_arret <@ v_paiement_defaut_range then
						null;
					else
						v_periode = v_periode - 1;
					end if;
			when v_paiement_terme = 'ECHU' then
					if p_date_arret <@ v_paiement_defaut_range then
						v_periode = v_periode - 1;
					else
						v_periode = v_periode - 2;
					end if;
			else
				null;
		end case;

		raise notice E'\t [ SELECT ] Recherche de defaut de paiement et informations liées';
		select id, ts_periode_debut, montant_cumule_maximal, montant_restant_du
		into v_id_paiement_defaut_en_cours, v_ts_periode_debut_defaut, v_paiement_defaut_encours_max, v_paiement_defaut_encours_actuel
		from paiement_defaut 
		where 
			not est_cloture
		and
			fk_location = p_id_location;

		if found then	
			v_defaut_actif_existe = true;
		else
			raise notice E'\t [ INFO ] Recherche dernier defaut cloturé';
			select ts_periode_fin
			into v_ts_periode_debut_defaut
			from paiement_defaut 
			where 
				est_cloture
			and
				fk_location = p_id_location 
			order by id desc limit 1;
		end if;

		v_ts_periode_debut_ultime = coalesce( v_ts_periode_debut_defaut, v_periode_debut_bail );

		raise notice E'\t [ VARS PAIEMENT DEFAUT ] \n
			\t\t v_periode : % \n
			\t\t v_defaut_actif_existe : % \n
			\t\t v_id_paiement_defaut_en_cours : % \n
			\t\t v_paiement_defaut_encours_max : % \n
			\t\t v_paiement_defaut_encours_actuel : % \n
			\t\t v_ts_periode_debut_defaut : % \n
			\t\t v_ts_periode_debut_ultime : %', v_periode, v_defaut_actif_existe, v_id_paiement_defaut_en_cours, v_paiement_defaut_encours_max, v_paiement_defaut_encours_actuel, v_ts_periode_debut_defaut, v_ts_periode_debut_ultime; 

		select * from donnees_loyer( p_id_location, v_ts_periode_debut_ultime, v_periode )
		into v_somme_loyers_attendus, v_somme_loyers_recus, v_delta;

		raise notice E'\t [ VARS FINANCE ]  \n
		\t\t v_somme_loyers_attendus : % \n
		\t\t v_somme_loyers_recus : % \n
		\t\t v_delta : %', v_somme_loyers_attendus, v_somme_loyers_recus, v_delta;

		if v_defaut_actif_existe then	
			raise notice E'\t [ IF ] DEFAUT EXISTE';

			if v_delta = 0 then 
				raise notice E'\t [ IF ] DELTA = 0 // ';
				raise exception E'\t [ LOGICAL ERROR ] Un delta = 0 impossible ds l''actualisation, un paiement a forcémment généré une mise à zéro, donc cloture du defaut et maj au moment du paiement. ';

			else
				raise notice E'\t [ ELSE ] DELTA != 0';

				raise notice E'\t [ UPDATE ] paiement_defaut';
				update paiement_defaut set
					montant_cumule_maximal = greatest( montant_cumule_maximal, v_delta ),
					montant_restant_du = v_delta
				where id = v_id_paiement_defaut_en_cours;
				
			end if;

		else 	
			raise notice E'\t [ ELSE ] DEFAUT NOT EXISTE';

			if v_delta = 0 then 
				raise notice E'\t [ IF ] DELTA = 0';
				raise notice E'\t [ NOOP ] Returning ...';
				return;

			else	
				raise notice E'\t [ ELSE ] DELTA != 0';

				raise notice E'\t [ SELECT ] premiere periode en defaut ds loyers_periodes_reference';
				select periode into v_ts_periode_debut_ultime
				from loyers_periodes_reference
				where 
					(
						( loyer_complet_recu is not null and loyer_complet_recu <> loyer_complet ) 
						OR
						 loyer_complet_recu is null
					)
				and
					periode <= v_periode
				and
					fk_location = p_id_location
				order by id asc limit 1;
	
				raise notice E'\t [ VARS ] v_ts_periode_debut_ultime : %, FOUND : %', v_ts_periode_debut_ultime, FOUND;
	
				raise notice E'\t [ INSERT ] CREATION DEFAUT ...';
				insert into paiement_defaut ( fk_location, ts_periode_debut, montant_cumule_maximal, montant_restant_du ) values
				( p_id_location, v_ts_periode_debut_ultime, v_delta, v_delta ) returning id into v_id_paiement_defaut_en_cours;
				raise notice E'\t [ INFO ] DEFAUT CREEE : %', v_id_paiement_defaut_en_cours;

			end if;

		end if;

		raise notice E'\t [ UPDATE ] loyers_periodes_reference ( v_ts_periode_debut_defaut : %, v_periode : % )', v_ts_periode_debut_defaut, v_periode; 
		update loyers_periodes_reference set
			est_periode_en_paiement_defaut = true
		where 
			periode BETWEEN v_ts_periode_debut_ultime AND v_periode
		and
			fk_location = p_id_location;
/*
		if v_id_paiement_defaut_en_cours is not null then
			raise notice E'\t [ INFO ] DEFAUT EXISTE. CALLING location_consommer_reserve_disponible';
			perform location_consommer_reserve_disponible( p_id_location, v_id_paiement_defaut_en_cours, p_date_arret );
		end if;
*/
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER;
COMMENT ON procedure location_actualiser_paiement_defaut  IS E'HELPER FUNCTION. Meca 1 : Mets à  jour les defaut de pai ement et les periodes en impayé ( table loyers_periodes_reference ). \n
	Appelable dircetement ou via pg_durable ( cron schedule )';
--call location_actualiser_paiement_defaut ( 9 );


DROP procedure IF EXISTS location_gerer_paiement_defaut( int, date ) CASCADE;
CREATE OR REPLACE procedure location_gerer_paiement_defaut ( p_id_location int, p_date_rcp date default current_date )
AS $$
	#variable_conflict use_variable

	declare 
		v_paiement_defaut_est_en_cours boolean = false;
		v_id_paiement_defaut_en_cours int = null;
		v_id_paiement_defaut_creation int = null;
		v_paiement_defaut_encours_max numeric( 10, 2 );
		v_paiement_defaut_encours numeric( 10, 2 );
		v_paiement_defaut_jour_demarrage int = ( select value::int from compte_parametres where label = 'paiement_defaut_jour_demarrage' );
		v_date_paiement_defaut date = make_date ( extract ( year from p_date_rcp )::int, extract ( month from p_date_rcp )::int, v_paiement_defaut_jour_demarrage );
		v_periode_debut_paiement_defaut periode_locative;
		v_periode_max_paiement_defaut periode_locative;
		v_periode_rcp periode_locative = extraire_periode_from_date( p_date_rcp );
		v_loyer_recus numeric( 10, 2 );
		v_loyer_attendus numeric( 10, 2 );
		v_date_debut_bail date = ( select lower( periode_occupation ) from location where id = p_id_location );
		v_periode_debut_bail periode_locative =  extraire_periode_from_date( v_date_debut_bail );
	BEGIN
		raise notice '[ FONCTION ] : location_gerer_paiement_defaut';
		-- TODO cas si entrée ds la periode impayée ?

		raise notice E'\t [ INFO ] Détermination de la période max en impayé ...';
		v_periode_max_paiement_defaut = v_periode_rcp; -- defaut ( considère que la periode de rcp est en impayé )
 

		-- mise à jour de la borne superieure de l'impayé, en fonction du jour ou l'on considère une période en paiement_defaut
		-- raise debug E'\t\t>> La période de rcp est en impayé. La borne supérieure des périodes en impayé est la periode de rcp.';
		if p_date_rcp < v_date_paiement_defaut then
			raise debug E'\t\t >> La période de rcp n''est pas en impayé. La borne supérieure des périodes en impayé sera la période précédente à la periode de rcp.';
			-- TODO créer un opérateur ?
			-- Gestion de la borne inferieure ultime ( debut bail )
			if v_periode_rcp > v_periode_debut_bail then
				v_periode_max_paiement_defaut = extraire_periode_from_date( ( p_date_rcp - interval '1 month' ):: date );
			end if;
		end if;

		raise notice '\t [ VARS ] v_periode_max_paiement_defaut : %', v_periode_max_paiement_defaut;


		-- My 1st Nested Block !
		raise debug '[ INFO ] Recherche d''impayé ...';
		begin
			-- données eventuelles sur l'impayé en cours
			select id, montant_cumule_maximal  
			into strict v_id_paiement_defaut_en_cours, v_paiement_defaut_encours_max 
			from paiement_defaut 
			where fk_location = p_id_location and not est_cloture;
	 
			if found then
				RAISE debug E'\t [ INFO ] Impayé existe pour cette location ( id : % ).', p_id_location;
				v_paiement_defaut_est_en_cours = true;
			end if;

		-- My 1st Exception !
		exception 
				when NO_DATA_FOUND then -- continue
					RAISE debug E'\t [ INFO ] Aucun impayé n''existe pour cette location ( id : % ).', p_id_location;
				when TOO_MANY_ROWS then -- exit
					RAISE debug E'\t [ LOGICAL ERROR ] Plusieurs impayés ouverts pour cette location ( id : % ).', p_id_location;
					RAISE;
		end;				
		raise debug '[ INFO ] Calcul des loyers attendus / recu / delta ...';
		-- recherche du delta de paiement sur la table des loyers periodes de reference
		-- un moyen de realiser / optimiser les 2 requetes suivantes ( CTE ? )
		select 
			sum( loyer_complet ) as somme_loyers_theoriques_attendus, 
			coalesce( sum( loyer_complet_recu ), 0.00 ) as somme_loyers_reels_recu,
			sum( loyer_complet ) - coalesce( sum( loyer_complet_recu ), 0.00 ) as encours_paiement_defaut
		into v_loyer_attendus, v_loyer_recus, v_paiement_defaut_encours
		from loyers_periodes_reference  
		where 
			periode <= v_periode_max_paiement_defaut 
		and
			fk_location = p_id_location
		group by fk_location;
	
		--est_periode_en_paiement_defaut = true
		raise debug E'\t [ VARS ] v_id_paiement_defaut_en_cours : %, v_paiement_defaut_encours_max : %, v_paiement_defaut_encours  : %, v_loyer_recus : %, v_loyer_attendus  : %, v_periode_rcp : %, v_periode_debut_paiement_defaut : %', v_id_paiement_defaut_en_cours, v_paiement_defaut_encours_max, v_paiement_defaut_encours, v_loyer_recus, v_loyer_attendus, v_periode_rcp, v_periode_debut_paiement_defaut;



		-- cas initial = pas impayé
		if not v_paiement_defaut_est_en_cours then
			raise debug '[ CAS 1 ] Absence d''impayé en cours';
			if v_loyer_recus = v_loyer_attendus then

				raise debug E'\t [ CAS 1.1 ] loyer attendus = loyers recus';
				raise debug E'\t >> NOOP';
				return;

			else
				raise debug E'\t [ CAS 1.2 ] loyer attendus <> loyers recus';
				raise debug E'\t >> Impayé à créer ?';

				raise debug E'\t [ VARS ] v_periode_debut_paiement_defaut : %, v_periode_max_paiement_defaut : %', v_periode_debut_paiement_defaut, v_periode_max_paiement_defaut;

				raise debug E'\t [ INFO ] Cas spécifique ou la periode de rcp = periode debut bail';

				raise debug E'\t [ INFO ] Recherche de la dernière période en impayé ( paiement null ou partiel ) anterieur a v_periode_max_paiement_defaut'; 
				select l.periode into v_periode_debut_paiement_defaut
				from loyers_periodes_reference l 
				where 
					(
						( l.loyer_complet_recu is not null and l.loyer_complet_recu <> loyer_complet ) 
						OR
						 l.loyer_complet_recu is null
					)
				and
					l.periode <= v_periode_max_paiement_defaut
				and
					l.fk_location = p_id_location
				order by id asc limit 1;

				raise notice '\t [ VARS ] v_periode_debut_paiement_defaut : %', v_periode_debut_paiement_defaut;

				if found then
					insert into paiement_defaut  ( fk_location, montant_cumule_maximal, montant_restant_du, ts_periode_debut ) values 
										( p_id_location, v_paiement_defaut_encours, v_paiement_defaut_encours, v_periode_debut_paiement_defaut ) 
					returning id into v_id_paiement_defaut_creation;
	
					update loyers_periodes_reference set est_periode_en_paiement_defaut = true 
					where 
						periode BETWEEN v_periode_debut_paiement_defaut AND v_periode_max_paiement_defaut
					and
						fk_location = p_id_location;
	
					raise debug E'\t [ INFO ] Impayé crée ( id : % )', v_id_paiement_defaut_creation;
				end if;

			end if;

		else

			-- MAJ des montants
			raise debug '[ CAS 0 ] Impayé en cours ( id : % )', v_id_paiement_defaut_en_cours;

			-- selection de la periode de debut d'impayé ( utile pour la maj des periodes )
			select periode into v_periode_debut_paiement_defaut
			from loyers_periodes_reference
			where 
				est_periode_en_paiement_defaut = true
			and
				fk_location = p_id_location
			order by id desc limit 1;


			if v_loyer_recus = v_loyer_attendus then
				raise debug E'\t [ CAS 0.1 ]  loyer attendus = loyers recus';
				raise debug E'\t >> Cloture Impayé';

				update paiement_defaut set
					montant_restant_du = 0, 
					ts_periode_fin = v_periode_rcp,
					est_cloture = true
				where id = v_id_paiement_defaut_en_cours;

			else
				raise debug E'\t [ CAS 0.2 ]  loyers totals attendus <> loyers recus ( l''impayé évolue mais n''est tjs pas cloturé ).';
				raise debug E'\t >> MAJ Impayé';

				update paiement_defaut set 
					-- montant_cumule_maximal = , 
					montant_restant_du = v_paiement_defaut_encours
				where id = v_id_paiement_defaut_en_cours;

			end if;

			-- update commun aux 2 cas précédents
			raise debug E'\t >> MAJ périodes en impayé ( v_periode_debut_paiement_defaut : %, v_periode_max_paiement_defaut : %', v_periode_debut_paiement_defaut, v_periode_max_paiement_defaut;
			update loyers_periodes_reference set est_periode_en_paiement_defaut = true 
			where periode BETWEEN v_periode_debut_paiement_defaut AND v_periode_max_paiement_defaut;

		end if;

	END
$$ LANGUAGE plpgsql SET search_path TO primmo security definer ;
COMMENT ON procedure location_gerer_paiement_defaut IS E'HELPER FUNCTION. Creéation ou maj d''un impayé, en comparant la somme des periodes dues et le monatnt total des loyers recus à la date du paimeent.';
-- call location_gerer_paiement_defaut ( 9 );
SET client_min_messages = debug;

DROP function IF EXISTS location_date_debut_paiement_defaut( int ) CASCADE;
CREATE OR REPLACE function location_date_debut_paiement_defaut( p_id_location int )
returns date
AS $$
	declare 
		v_date_dernier_paiement_defaut date  = ( select ts_periode_fin from paiement_defaut where fk_location = p_id_location and not est_cloture );
	BEGIN
		raise notice 'FONCTION : location_date_debut_paiement_defaut';

		if found and v_date_dernier_paiement_defaut is not null then
			raise notice 'paiement_defaut trouvé pour la location : %', p_id_location;

			return ( 
				select min( ts_date_debut ) from loyers_periodes_reference 
				where
					fk_location = p_id_location 
				and 
					periode > to_char( v_date_dernier_paiement_defaut, 'YYYY_MM' )
				and
					est_periode_en_paiement_defaut = true
			);
		else
			raise notice 'aucun paiement_defaut trouvé pour la location : %', p_id_location;

			return ( 
				select min( ts_date_debut ) from loyers_periodes_reference 
				where 
					fk_location = p_id_location 
				and 
					est_periode_en_paiement_defaut = true 
			);   
		end if;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security definer strict volatile;
COMMENT ON function location_date_debut_paiement_defaut IS E'HELPER FUNCTION. Recherche la date du dernier paiement_defaut.';
select location_date_debut_paiement_defaut ( 33 );


DROP function IF EXISTS location_paiement_defaut_est_en_cours ( int, boolean ) CASCADE;
CREATE OR REPLACE function location_paiement_defaut_est_en_cours ( p_id_location int )
returns boolean
AS $$
	declare 
		v_loyer_recus numeric( 10, 2 );
		v_loyer_attendus numeric( 10, 2 );
		v_nb_paiement_defaut int = 0;
	BEGIN
		raise notice 'FONCTION : location_rechercher_paiement_defaut';

		raise notice 'MAJ DES PERIODES DUES ...';

		v_nb_paiement_defaut = ( select count( id ) from paiement_defaut where fk_location = p_id_location and est_cloture = false );
		raise notice 'v_nb_paiement_defaut  : %', v_nb_paiement_defaut ;

		if v_nb_paiement_defaut = 1 then
			return true;
		elsif v_nb_paiement_defaut = 0 then
			return false;
		elsif v_nb_paiement_defaut > 1 then
			raise exception E'[ ERROR ] : % impayés en cours pour la location : %. \n
				A tout moment, un seul paiement_defaut actif est possible par location \n
				Action Administrateur Requise.', v_nb_paiement_defaut, p_id_location;
		end if;
	END
$$ LANGUAGE plpgsql SET search_path TO primmo security DEFINER;
COMMENT ON function location_paiement_defaut_est_en_cours IS E'HELPER FUNCTION. Recherche si un impayé est en cours.';
select location_paiement_defaut_est_en_cours ( 9 );


DROP function IF EXISTS location_consommer_reserve_disponible ( int ) CASCADE;
CREATE OR REPLACE function location_consommer_reserve_disponible( p_id_location int  )
returns void
AS $$
	declare 
		v_reserve_disponible numeric( 10, 2 ) = ( select reserve_disponible from location where id = p_id_location for update );
		v_paiement_defaut_encours numeric( 10, 2 );
		v_montant_affecte numeric( 10, 2 );
		v_id_loyer_cree int;
		v_loyer_periode int;
		v_periode_solde numeric( 10, 2 );
		v_est_periode_reglee boolean = false;
		v_id_periode_ref int;
		v_loyer_recu numeric( 10, 2 );
		v_loyer_attendu numeric( 10, 2 );
		v_loyer_hc numeric( 10, 2 );
		v_loyer_hc_recu numeric( 10, 2 ) = 0;
		v_loyer_charges_recu numeric( 10, 2 ) = 0;
		v_loyer_charges numeric( 10, 2 );
		v_periode_reliquat numeric( 10, 2 );
		v_pourcentage_periode numeric( 10, 2 );
		v_tresorerie_imputee numeric( 10, 2 );
	BEGIN
		raise notice '[ FONCTION ] : location_consommer_reserve_disponible';
-- QUAND DECLENCHER ? MOMENTUM ?

-- 0 - prendre la reserve dispo
-- 0.1 - loop tant que disponible
-- 1 - gerer l'affectation de la reserve 
	-- 1.1 - gerer les periodes dues ( cherche à solder )
	-- 1.2 - gérer les défaut ( éventuellement gérables seul )
		-- depuis un loyer
		-- depuis une affectation de réserve

		raise notice E'\t [ INFO ] - gestion / consommation de la RESERVE DISPONIBLE';
		raise notice E'\t [ VARS ] v_reserve_disponible : %', v_reserve_disponible;

		if v_reserve_disponible = 0 then
			raise notice E'\t [ INFO ] RESERVE = 0. EXIT ...';
			return;
		elsif v_reserve_disponible < 0 then
			raise exception '[ LOGICAL ERROR ] Réserve inférieur à 0 ( impossible )';
		else
			raise notice E'\t [ INFO ] RESERVE > 0';

			raise notice E'\t [ LOOP START ] << reserve >>';
			<< reserve >>
			while v_reserve_disponible > 0 loop

				raise notice E'\t\t [ LOOP START ] << loyers_periodes_dues >>';
				<< loyers_periodes_dues >>
				for v_id_periode_ref, v_loyer_periode, v_loyer_attendu, v_loyer_hc, v_loyer_charges, v_loyer_recu IN
					select l.id, l.periode, l.loyer_complet, l.loyer_hc, l.loyer_charges, coalesce( l.loyer_complet_recu, 0 )
					from loyers_periodes_reference l 
					where 
						(
							( l.loyer_complet_recu is not null and l.loyer_complet_recu <> loyer_complet ) 
							OR
							 l.loyer_complet_recu is null
						)
					and
						l.est_periode_due is true
					and
						l.fk_location = p_id_location
					order by id asc
				loop
					v_periode_reliquat = v_loyer_attendu - v_loyer_recu;
					raise notice E'\t\t [ VARS ] € : v_loyer_periode : %, v_loyer_attendu : %, v_loyer_recu : %, v_periode_reliquat : %', v_loyer_periode, v_loyer_attendu, v_loyer_recu, v_periode_reliquat;
					raise notice E'\t\t [ VARS ] v_id_periode_ref : %, v_loyer_periode : %', v_id_periode_ref, v_loyer_periode;

					if v_reserve_disponible >= v_periode_reliquat then
						raise notice E'\t\t [ INFO ] MONTANT RESERVE DISPO >= reliquat de la periode )';
	
						v_tresorerie_imputee = v_loyer_attendu - v_loyer_recu;
						v_reserve_disponible = v_reserve_disponible - v_tresorerie_imputee;
	
						v_loyer_recu = v_loyer_attendu;
						v_loyer_hc_recu = v_loyer_hc; 
						v_loyer_charges_recu = v_loyer_hc_recu;

						v_est_periode_reglee = true;

					else 
						raise notice E'\t\t [ INFO ] MONTANT RESERVE DISPO < reliquat de la periode )';

						v_tresorerie_imputee = v_reserve_disponible;
						v_reserve_disponible = 0;
						v_loyer_recu = v_loyer_recu + v_tresorerie_imputee;

					end if;

					v_pourcentage_periode = ( v_tresorerie_imputee::numeric / v_loyer_attendu::numeric )::numeric( 10, 2 ) * 100;

					raise notice E'\t\t\t [ VARS ] € : v_tresorerie_imputee : %, v_reserve_disponible : %, v_loyer_recu : %', v_tresorerie_imputee, v_reserve_disponible, v_loyer_recu;

					raise notice E'\t\t [ UPDATE ] location'; 
					update location 
						set reserve_disponible = v_reserve_disponible
					where id = p_id_location;

					raise notice E'\t\t [ INSERT ] avances_reserve_percues';
					insert into avances_reserve_percues ( montant_percu, fk_location, fk_loyers_periodes_reference, pourcentage_periode ) values 
					( v_tresorerie_imputee, p_id_location, v_id_periode_ref, v_pourcentage_periode );
	
					raise notice E'\t\t [ UPDATE ] loyers_periodes_reference'; 
					update loyers_periodes_reference set 
						loyer_complet_recu = v_loyer_recu,
						loyer_hc_recu = v_loyer_hc_recu,
						loyer_charges_recu = v_loyer_charges_recu,
						est_periode_reglee = v_est_periode_reglee
					where fk_location = p_id_location and id = v_id_periode_ref;
				
				if v_reserve_disponible = 0 then
					return;
				end if;

				raise notice E'\t [ LOOP ITER ] << loyers_periodes_dues >>';
				end loop;
				raise notice E'\t [ LOOP END ] << loyers_periodes_dues >>';

			if not FOUND then
				exit reserve;
			end if;

			raise notice E'\t [ LOOP ITER ] << reserve >>';
			end loop;
			raise notice E'\t [ LOOP END ] << reserve >>';
		end if;

	END
$$ LANGUAGE plpgsql SET search_path TO primmo security definer STRICT;
COMMENT ON function location_consommer_reserve_disponible IS E'HELPER FUNCTION. Permet de gérer la reserve disponible d''une location, sans paiement de loyer. RAF si id_defaut est NULL ( géré par le mode STRICT ), et si les loyers sont à jour.';

