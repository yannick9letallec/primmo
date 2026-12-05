-- SQL
set search_path to primmo, public;

-- psql
\set env primmo

\echo :env

DROP FUNCTION IF EXISTS f_trg_charges_insert_verifier_adjacence CASCADE;
CREATE OR REPLACE FUNCTION f_trg_charges_insert_verifier_adjacence()
RETURNS TRIGGER as $$
 DECLARE
  counter int = 0;
  rid integer;
  periode_charge daterange;
 BEGIN
  raise notice 'FUNCTION : f_trg_charges_insert_verifier_adjacence WKS ! ';
  raise notice 'Type charge : %', NEW.fk_type_charge;

  -- TODO : on vérifie que les dates sont bien adjacentes

 SELECT id, periode INTO rid, periode_charge FROM charges WHERE fk_type_charge = NEW.fk_type_charge AND id != NEW.id ORDER BY id DESC LIMIT 1;

 IF FOUND THEN  

	raise notice 'FUND :) ';
 	IF NOT NEW.periode -|- periode_charge THEN

		-- cas impossible. En attente d'une solution spécifique EAU ( estimative / réelle )
	  	if new.fk_type_charge = 1 then
			-- PB : adjacence et overlapping ?
			raise notice 'EAU / Traitement spécifique ( facture estimative et réelles sur la même période ) ';
 	 	ELSIF new.fk_type_charge = 9999 or new.fk_type_charge = 7777 THEN
 			raise notice 'Charges Exceptionnelles ( collective ou individuelle ). RAF. '; 	
	  	else 
 	  		raise exception 'Type Charge : %. Last ID : %, nouvel id : %, Périodes non adjacentes ... ancienne : %, nouvelle : %, inexistante : %', 
			 new.fk_type_charge, rid, NEW.id, periode_charge, NEW.periode, OLD.periode;
	  	end if;

 	 ELSE
 	  	raise NOTICE 'Adjacente OK ( % ) avec la dernière période ( % ) présédente pour le même type de charges ... Continuation.', 
		NEW.periode, periode_charge;  
 	END IF;

 ELSE
	raise notice '[ OK ] - NOOP - NOT FUND - Premier insert pour ce type de charge : %.', NEW.fk_type_charge;
 END IF;

   RETURN NEW;
 END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_charges_insert_verifier_adjacence IS 'TRIGGER qui s''assure de la bonne adjacence des périodes de factures lors de l''ajout d''une nouvelle charge.';


DROP FUNCTION IF EXISTS f_trg_charges_insert_update_cloturabilite_charges_locatation CASCADE;
CREATE OR REPLACE FUNCTION f_trg_charges_insert_update_cloturabilite_charges_locatation()
RETURNS TRIGGER as $$
 DECLARE
	r record;
 BEGIN
  raise notice 'FUNCTION : f_trg_charges_insert_update_cloturabilite_charges_locatation WKS ! ';
  raise notice 'Type charge : %', NEW.fk_type_charge;

	  -- recherche des charges cloturables
	  FOR r IN
	    select l.id, periode_occupation 
		from location l
		inner join actif a on a.id = l.fk_actif 
		inner join bien b on b.id = a.fk_bien
		where not est_charge_cloture 
			and not est_charge_cloturable 
			and b.config::jsonb ? 'charges_recuperables'
	  LOOP
	    -- si date fin bail ...  les charges deviennent cloturables ... et on cherche à les marquer ainsi
	    IF upper( r.periode_occupation ) IS NOT NULL THEN
	      raise notice 'Fin de bail trouvée : %, location id %', upper( r.periode_occupation ), r.id;
	      
	      update location set est_charge_cloturable = regularisation_est_cloturable( r.id ) where id = r.id;
	    END IF;
	
	  END LOOP;

   RETURN NEW;
 END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_charges_insert_update_cloturabilite_charges_locatation IS 'TRIGGER qui met à jour l''aspect CLOTURABILITE des charges du locataire. Pour les locations éligibles ( dont le bien dispoe de charges_recuperables ).';


DROP FUNCTION IF EXISTS f_trg_charges_map_lo CASCADE;
CREATE OR REPLACE FUNCTION f_trg_charges_map_lo()
RETURNS TRIGGER as $$
 DECLARE
  base_path text := 'CHARGES/Scripts/TEST/Files/FACTURES/';
  type_path text;
  final_path text;
  periode_charge daterange;
  oid int;
 BEGIN
  raise notice 'FUNCTION : f_trg_charges_map_lo WKS ! ';
  raise notice 'Type charge : %, file_name : %', NEW.fk_type_charge, NEW.file_name;

	if new.file_name is not null then 
		raise notice 'File Name : %', NEW.file_name;

		case 
			when new.fk_type_charge = 0 then
				type_path := 'REMISE/';
			when new.fk_type_charge = 1 then
				type_path := 'EAU/';
			when new.fk_type_charge = 2 then
				type_path := 'GAZ/';
			when new.fk_type_charge = 3 then
				type_path := 'ELEC/';
			when new.fk_type_charge = 4 then
				type_path := 'PETROL/';
			when new.fk_type_charge = 5 then
				type_path := 'PELLET/';
			when new.fk_type_charge = 6 then
				type_path := 'BOIS/';
			when new.fk_type_charge = 7 then
				type_path := 'FIOUL/';
			when new.fk_type_charge = 8888 then
				type_path := 'TEOM/';
			when new.fk_type_charge = 9999 then
				type_path := 'EXCEPT/';
		end case;

		final_path := base_path || type_path || new.file_name;
		raise notice 'Full Path : %', final_path;
		
		select lo_import( final_path ) into oid;

		raise notice 'OID : %', oid;

		raise notice 'NEW : %', new;
		new.loid := oid;
		raise notice 'NEW : %', new;
 		-- SQL side : 
			-- importer le lo en fonction du 'file_name' ( fichier => OLD )
			-- recupérer et enregistrer l'OID
	end if;

  -- determiner le base_path en fonction du type de charges
  -- importer le lo en fonction du 'file_name' ( fichier => OLD )
  -- stocker l'OID correspondant
   
   RETURN new;
 END
$$
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_charges_map_lo IS 'TRIGGER qui (auto) upload le fichier d''une facture dans un lo;';

--
-- LOCATION
--
DROP FUNCTION IF EXISTS f_trg_location_bef_insert;
CREATE OR REPLACE FUNCTION f_trg_location_bef_insert()
RETURNS TRIGGER as $$
 DECLARE
	fk text;
 BEGIN
	raise notice E'T_FUNCTION : f_trg_location_bef_insert ! ';

	 fk=( SELECT ROLE FROM personas WHERE id = NEW.fk_personas );

	raise notice E'\t [ IF ] Si date_signature_bail IS NULL > date_signature_bail =  lower( NEW.periode_occupation )';
	if NEW.date_signature_bail is null then
		raise notice E'\t [ AFFECT ] date_signature_bail =  lower( NEW.periode_occupation )';
		NEW.date_signature_bail = lower( NEW.periode_occupation );
	end if;

	-- CHECK locataire value
	 IF fk <> 'locataire' then
	 	raise exception 'Le rôle du personas enregistré dans la table location doit être de type ''locataire'' . ';
	 END IF;

	if NEW.montant_caution_restituee is not null then
		NEW.est_caution_restituee = true;
	end if;

	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_location_bef_insert IS E'On s''assure que le app_role du personas de la table location ( fk_personas ) soit bien ''locataire''. \n
	Et on mets a jour les période dues pour le locataire.';


DROP FUNCTION IF EXISTS f_trg_location_aft_insert_creer_periodes_de_references cascade;
CREATE OR REPLACE FUNCTION f_trg_location_aft_insert_creer_periodes_de_references()
RETURNS TRIGGER as $$
 #variable_conflict use_variable
 
 DECLARE
	v_periode periode_locative;
	v_periode_numero int = 1;
	est_periode_due boolean; -- true for the 1st loop run / only var to be resolved by the compiler directive
	v_est_prorata boolean = false; -- true for the 1st loop run
	v_date_debut_bail date = ( SELECT lower( new.periode_occupation ) );
	ts_date_mise_en_service date = ( select b.ts_date_mise_en_service from bien b
										inner join actif a on a.fk_bien = b.id
										inner join location l on l.fk_actif = a.id 
										where l.id = new.id );
	v_start_date date = ( select greatest( v_date_debut_bail, ts_date_mise_en_service ) ); -- pour gérer les reprises de bail
	v_end_date date = ( select date_add( v_start_date, INTERVAL '100 year' ) );
	v_date_fin_periode date;
	v_nb_jours_consommes int;
 BEGIN
	raise notice 'T_FUNCTION : f_trg_location_aft_insert_creer_periodes_de_references ! ';
	-- la location est crée, le bail commence donc à la date lower( periode_occupation ) et on crée 100 ans de colonne temporelle. 
	 
	raise notice 'v_start_date : %, v_end_date : %, v_date_debut_bail : %, ts_date_mise_en_service : % ', v_start_date, v_end_date, v_date_debut_bail, ts_date_mise_en_service;

	while v_start_date <= v_end_date loop
		raise notice 'START LOOP'; 

		v_periode = ( select to_char( v_start_date, 'YYYY_MM' ) )::periode_locative;
		v_date_fin_periode = ( select to_date( v_periode || '_' || lire_dernier_jour_du_mois( v_periode::periode_locative ), 'YYYY-MM-DD' ) );

		-- pour le premier mois ( prorata ? )
		if ( v_start_date = v_date_debut_bail ) OR ( v_start_date = ts_date_mise_en_service ) then
			raise notice 'v_start_date = v_date_debut_bail';

			v_nb_jours_consommes = extract( day from v_date_fin_periode ) - extract( day from v_date_debut_bail );   
			if extract( day from v_date_debut_bail ) <> 1 then 
				v_est_prorata = true;
			end if;

			INSERT INTO loyers_periodes_reference ( fk_location, ts_date_debut, ts_date_fin, periode_numero, periode, loyer_complet, loyer_hc, loyer_charges, nb_jours_consommes, est_prorata ) VALUES 
		 	( NEW.id, v_start_date, v_date_fin_periode, v_periode_numero, v_periode, calculer_prorata( v_start_date, 'E', new.loyer_complet ), calculer_prorata( v_start_date,'E', NEW.loyer_hc ), calculer_prorata( v_start_date, 'E', NEW.loyer_charges ), v_nb_jours_consommes, v_est_prorata );

		else
		 	raise notice 'v_start_date != v_date_debut_bail';
	
		 	INSERT INTO loyers_periodes_reference ( fk_location, ts_date_debut, ts_date_fin, periode_numero, periode, loyer_complet, loyer_hc, loyer_charges, nb_jours_consommes ) VALUES 
		 	( NEW.id, to_date( v_periode || '_01', 'YYYY-MM-DD' ), v_date_fin_periode, v_periode_numero, v_periode, NEW.loyer_complet, NEW.loyer_hc, NEW.loyer_charges, lire_dernier_jour_du_mois( v_periode ) );
		
		end if;		
 		 
		v_periode_numero = v_periode_numero + 1;
		v_start_date = date_add( v_start_date, INTERVAL '1 month' );
	 end loop;
	raise notice 'END LOOP';

	-- si enregistrement tardif, mermet de maj les periodes dues
	call location_mettre_a_jour_periode_dues ( new.id );
	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_location_aft_insert_creer_periodes_de_references IS E'TRG_FUNCTION. A chaque création de location on crée 100 ans de période locatives dans une table ro de référence des loyers utile pour savoir si tous les loyers ont été payés. \n
	On en profite pour mettre à jour les marqueurs : periode_dues et periode_en_impaye';


DROP FUNCTION IF EXISTS f_trg_location_aft_insert_maj_liberation_paiement_location_precedente cascade;
CREATE OR REPLACE FUNCTION f_trg_location_aft_insert_maj_liberation_paiement_location_precedente()
RETURNS TRIGGER as $$
 #variable_conflict use_variable
 
DECLARE
	date_debut_nouveau_bail date = lower( new.periode_occupation );
	id_location_precedente int = ( select id from location 
									where 
										fk_actif = new.fk_actif 
									and
										date_debut_nouveau_bail < upper( periode_occupation )
									and
										date_debut_nouveau_bail >= coalesce( date_depart_reelle, date_rcp_dde_conge ) 
									order by id desc limit 1 ); -- plusierus baux peuvent etre retournés on veut le dernier

begin
	raise notice 'T_FUNCTION : f_trg_location_aft_insert_maj_liberation_paiement_location_precedente ! ';
	raise notice 'date_debut_nouveau_bail : %, id_location_precedente : %, actif : %', date_debut_nouveau_bail, id_location_precedente, new.fk_actif;

	if id_location_precedente is not null then
		update location set date_liberation_paiement = date_debut_nouveau_bail where id = id_location_precedente;		
	end if;
	
	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_location_aft_insert_maj_liberation_paiement_location_precedente IS E'TRG_FUNCTION. Si une ancienne location existe pour l''actif nouvellement loué, on cherche à mettre à jour la date_de_liberation de paiement / poser la date de cloture des comptes de l''ancienne location.';


DROP FUNCTION IF EXISTS f_trg_location_aft_insert_confirmer_reservation cascade;
CREATE OR REPLACE FUNCTION f_trg_location_aft_insert_confirmer_reservation()
RETURNS TRIGGER as $$
 #variable_conflict use_variable
 
DECLARE
begin
	raise notice 'T_FUNCTION : f_trg_location_aft_insert_confirmer_reservation ! ';

	if new.fk_reservation is not null then
		update reservation_percues set est_confirme = true where id = new.fk_reservation;		
	end if;
	
	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_location_aft_insert_confirmer_reservation IS E'TRG_FUNCTION. Si une reservation existe, confirmation.';



DROP FUNCTION IF EXISTS f_trg_location_aft_update;
CREATE OR REPLACE FUNCTION f_trg_location_aft_update()
RETURNS TRIGGER as $$
 DECLARE
	date_fin_bail date = ( select upper( new.periode_occupation ) );
	date_fin_bail_reelle date = ( select coalesce( new.date_liberation_paiement, upper( new.periode_occupation ) ) );
	p_periode periode_locative = ( select extraire_periode_from_date( date_fin_bail_reelle ) );
	p_loyer_complet numeric( 10, 2 ); 
	p_loyer_hc numeric( 10, 2 ); 
	p_loyer_charges numeric( 10, 2 );
 BEGIN
	-- appel sur maj de periode_occupation / date_liberation_paiement
	-- EN 1er, on veut une fin de bail. 
		-- Ensuite, on s'adapte entre la date de départ reelle qui conditionne la date minimum de relocation
		-- et la date de libération de paiement qui permet de cloturer les comptes
	--> si date fin bail => 
		-- maj loyer attendu sur la periode 
		-- supprime from loyers_periodes_reference 
	--> les gardes sont imposées par la reprise de données. Et permettre le trigger sur l'insert ... ( avec une fin de bail ou pas )

	raise notice 'T_FUNCTION : f_trg_location_aft_update ! ';

	select calculer_prorata( date_fin_bail_reelle, 'S', loyer_complet ),
		calculer_prorata( date_fin_bail_reelle, 'S', loyer_hc ),
		calculer_prorata( date_fin_bail_reelle, 'S', loyer_charges )
	into p_loyer_complet, p_loyer_hc, p_loyer_charges
	from loyers_periodes_reference
		where fk_location = new.id
		and	
			periode = p_periode; 

	raise notice 'date_fin_bail : %, date_fin_bail_reelle : %, p_periode : %', date_fin_bail, date_fin_bail_reelle, p_periode;
	raise notice 'p_loyer_complet : %, p_loyer_hc : %, p_loyer_charges : %', p_loyer_complet, p_loyer_hc, p_loyer_charges; 

	raise notice E'\t [ IF ] FIN DE BAIL REELLE TROUVEE ';
	if date_fin_bail_reelle is not null then
		raise notice E'\t [ DELETE ] des periodes inutiles ds loyers_periodes_reference ...';
		delete from loyers_periodes_reference 
			where fk_location = new.id 
			and 
				periode > p_periode;

		-- a chaque upd / ins on met à jour si periode_occupation ou date_libearation change ... on est sur d'avoir la bonne mise a jour du loyer / charges attendus...
		raise notice E'\t [ UPDATE ] loyers_periodes_reference ( set dernieres periode due )';
		update loyers_periodes_reference set
			ts_date_fin = date_fin_bail_reelle,
			loyer_complet = p_loyer_complet,
			loyer_hc =  p_loyer_hc,
			loyer_charges = p_loyer_charges
		where fk_location = new.id
		and	
			periode = p_periode; 

		-- raise notice E'\t [ CALL ] location_actualiser_paiement_defaut ';
		-- call location_actualiser_paiement_defaut ( NEW.id );
	end if;

	if new.montant_caution_restituee is not null then
		-- aussi simple que ca ! Si regul ( donc on sait que la location fait l''objet d''une régul, alors on la ferme par est_soldee = true, si la location n'est pas ds la regul, pas de pb :)
		update regularisation set est_soldee = true where fk_location = new.id;
	end if;

	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_location_aft_update IS 'TRIGGER. Le but est de supprimer les périodes de références de loyer inutiles de la table ''loyers_periodes_reference''.';

DROP FUNCTION IF EXISTS f_location_aft_update_montant_caution_restituee;
CREATE OR REPLACE FUNCTION f_location_aft_update_montant_caution_restituee()
RETURNS TRIGGER as $$
 DECLARE
	v_old numeric( 10, 2 ) = OLD.montant_caution_restituee;
	v_new numeric( 10, 2 ) = NEW.montant_caution_restituee;
	v_id_caution_percue numeric( 10, 2 );
 begin
	
		raise notice 'T_FUNCTION : f_location_aft_update_montant_caution_restituee';
		raise notice '[ NEW ] : %', jsonb_pretty( to_jsonb( NEW ) );
		raise notice '[ OLD ] : %', jsonb_pretty( to_jsonb( OLD ) );

		-- enregistrement du flux sortant
		if v_old is null AND v_new is not null then
			-- if v_new is null OR v_new is not distinct from v_old then
			insert into caution_percues ( direction, montant_percu, fk_location ) values ( 'OUT', v_new, NEW.id ) returning id into v_id_caution_percue;

			NEW.est_caution_restituee = true;
			raise notice 'CAUTION REPUTEE RESTITUEE. ID PAIEMENT : %', v_id_caution_percue;
		end if;
	
		-- le moment est le bon pour solder le provisionnement
		if OLD.reserve_disponible > 0 then
			raise notice '[ INFO ] reserve disponible trouvée ( % € )', OLD.reserve_disponible;
			insert into avances_reserve_percues ( direction , fk_location, montant_percu ) values ( 'OUT', NEW.id, OLD.reserve_disponible );

			NEW.est_reserve_restituee = true;
			NEW.reserve_disponible = 0;
		end if;

	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_location_aft_update_montant_caution_restituee IS 'TRIGGER. Pour la mise a jour du ''montant_caution_restituee'' on crée les enregistrement pour la restitution de la caution et de la reserve si elle existe.';


DROP FUNCTION IF EXISTS f_trg_personas_map_primmo_hub_account;
CREATE OR REPLACE FUNCTION f_trg_personas_map_primmo_hub_account()
RETURNS TRIGGER as $$
 DECLARE
 	fk text;
	menage_pwd text = ( select config -> 'menage' -> 'mdp_menage' from bien where 
						id = ( location_obtenir_bien( new.id ) ) 
						and config @? '$.menage.gestion_menage' );
	email text = ( select email from personas );
 BEGIN
	if email is null then
		raise exception 'L''email du locataire ( personas ) est requis pour enregistrer une location';
	end if;
 	-- repose sur dblink
	-- tout nouveau locataire se voit créer un compte ds la db primmo_hub
	-- si date_fin_bail alors, et si droit à la connexion, alors fin des droits
	 fk = ( SELECT ROLE FROM personas WHERE id = NEW.fk_personas );

	 IF fk <> 'locataire' then
	 	raise exception 'Le rôle du personas enregistré dans la table location doit être de type ''locataire'' . ';
	 END IF;

	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_personas_map_primmo_hub_account IS 'Si le role est locataire, créer un compte dans la base de données primmo_hub. Logique User Mapping au niveau applicatif.';


DROP FUNCTION IF EXISTS f_trg_location_tiers_insert cascade;
CREATE OR REPLACE FUNCTION f_trg_location_tiers_insert()
RETURNS TRIGGER as $$
 DECLARE
	fk text;
 BEGIN
	 fk = ( SELECT ROLE FROM personas WHERE id = NEW.fk_personas );

	 IF fk = 'locataire' then
	 	raise exception 'Le rôle du personas enregistré dans la table tiers ne peut être de type ''locataire''. Tout est OK sauf locataire.';
	 END IF;

	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_location_tiers_insert IS 'on s''assure que le app_role du personas de la table location ( fk_personas ) ne soit pas ''locataire''. ';


DROP FUNCTION IF EXISTS f_trg_gestionnaire_actif_insert_or_update cascade;
CREATE OR REPLACE FUNCTION f_trg_gestionnaire_actif_insert_or_update()
RETURNS TRIGGER as $$
 DECLARE
	fk text;
 BEGIN
	 fk=( SELECT ROLE FROM personas WHERE id = NEW.fk_personas );

	 IF fk <> 'gestionnaire' then
	 	raise exception 'Le rôle du personas enregistré dans la table gestionjaire_actif doit être de type ''gestionnaire''.';
	 END IF;

	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo SECURITY DEFINER;
COMMENT ON FUNCTION f_trg_gestionnaire_actif_insert_or_update IS 'on s''assure que le app_role du personas de la table  ( f_trg_gestionnaire_actif_insert_or_update ) soit bien ''gestionnaire''. ';
--
--
-- TRIGGER CREATION
--
--	TABLE : charges

DROP TRIGGER IF EXISTS trg_charges_insert_verifier_adjacence ON charges;
CREATE OR REPLACE TRIGGER trg_charges_insert_verifier_adjacence 
BEFORE INSERT ON charges
FOR EACH ROW EXECUTE FUNCTION f_trg_charges_insert_verifier_adjacence();


DROP TRIGGER IF EXISTS trg_charges_insert_update_cloturabilite_charges_locatation ON primmo.charges;
CREATE OR REPLACE TRIGGER trg_charges_insert_update_cloturabilite_charges_locatation 
BEFORE INSERT ON :env.charges
FOR EACH ROW EXECUTE FUNCTION :env.f_trg_charges_insert_update_cloturabilite_charges_locatation();
-- will call :
  -- primmo_bash_dev_est_cloturable
  -- do th e cloture

DROP TRIGGER IF EXISTS trg_charges_lo_insert ON charges;
CREATE OR REPLACE TRIGGER trg_charges_lo_insert 
BEFORE INSERT ON charges
FOR EACH ROW EXECUTE FUNCTION f_trg_charges_map_lo();


--	TABLE : location
DROP TRIGGER IF EXISTS t_10_location_bef_insert ON location;
CREATE OR REPLACE TRIGGER t_01_location_bef_insert 
BEFORE INSERT ON location
FOR EACH ROW EXECUTE FUNCTION f_trg_location_bef_insert();

DROP TRIGGER IF EXISTS t_20_location_aft_insert_creer_periodes_de_references ON location;
CREATE OR REPLACE TRIGGER t_20_location_aft_insert_creer_periodes_de_references 
AFTER INSERT ON location
FOR EACH ROW EXECUTE FUNCTION f_trg_location_aft_insert_creer_periodes_de_references();

DROP TRIGGER IF EXISTS t_30_location_aft_insert_maj_liberation_paiement_location_precedente ON location;
CREATE OR REPLACE TRIGGER t_30_location_aft_insert_maj_liberation_paiement_location_precedente
AFTER INSERT ON location
FOR EACH ROW EXECUTE FUNCTION f_trg_location_aft_insert_maj_liberation_paiement_location_precedente();

DROP TRIGGER IF EXISTS t_40_location_aft_insert_confirmer_reservation ON location;
CREATE OR REPLACE TRIGGER t_40_location_aft_insert_confirmer_reservation
AFTER INSERT ON location
FOR EACH ROW EXECUTE FUNCTION f_trg_location_aft_insert_confirmer_reservation();


DROP TRIGGER IF EXISTS t_50_location_aft_update ON location;
CREATE OR REPLACE TRIGGER t_50_location_aft_update
AFTER insert or update of periode_occupation, date_liberation_paiement ON location -- of periode_occupation, date_liberation_paiement 
FOR EACH ROW EXECUTE FUNCTION f_trg_location_aft_update();

DROP TRIGGER IF EXISTS t_60_location_aft_update_montant_caution_restituee ON location;
CREATE OR REPLACE TRIGGER t_60_location_aft_update
AFTER insert or update of montant_caution_restituee ON location -- of periode_occupation, date_liberation_paiement 
FOR EACH ROW EXECUTE FUNCTION f_location_aft_update_montant_caution_restituee();


DROP TRIGGER IF EXISTS trg_location_tiers_insert ON location_tiers;
CREATE OR REPLACE TRIGGER trg_location_tiers_insert 
BEFORE INSERT ON location_tiers
FOR EACH ROW EXECUTE FUNCTION f_trg_location_tiers_insert();


--	TABLE : personas
-- DROP TRIGGER IF EXISTS trg_personas_create_primmo_hub_account ON primmo.personas;
-- CREATE OR REPLACE TRIGGER trg_personas_map_primmo_hub_account 
-- AFTER INSERT or update ON primmo.personas
-- FOR EACH ROW EXECUTE FUNCTION primmo.f_trg_personas_map_primmo_hub_account ();


--	TABLE : gestionnaire_actif
DROP TRIGGER IF EXISTS trg_location_tiers_insert ON location_tiers;
	CREATE OR REPLACE TRIGGER trg_gestionnaire_actif_insert_or_update
	BEFORE INSERT or update ON gestionnaire_actif
	FOR EACH ROW EXECUTE FUNCTION f_trg_gestionnaire_actif_insert_or_update();

\q
