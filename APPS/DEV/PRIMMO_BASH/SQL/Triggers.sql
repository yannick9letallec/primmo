-- SQL
set search_path to primmo_bash_dev, public;

-- psql
\set env primmo_bash_dev

\echo :env

DROP FUNCTION IF EXISTS primmo_bash_dev.f_trg_charges_insert_verifier_adjacence CASCADE;
CREATE OR REPLACE FUNCTION primmo_bash_dev.f_trg_charges_insert_verifier_adjacence()
RETURNS TRIGGER as $$
 DECLARE
  r locataire%rowtype;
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
LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER;
COMMENT ON FUNCTION :env.f_trg_charges_insert_verifier_adjacence IS 'TRIGGER qui s''assure de la bonne adjacence des périodes de factures lors de l''ajout d''une nouvelle charge.';


DROP FUNCTION IF EXISTS primmo_bash_dev.f_trg_charges_insert_update_cloturabilite_charges_locatation CASCADE;
CREATE OR REPLACE FUNCTION primmo_bash_dev.f_trg_charges_insert_update_cloturabilite_charges_locatation()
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
LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER;
COMMENT ON FUNCTION :env.f_trg_charges_insert_update_cloturabilite_charges_locatation IS 'TRIGGER qui met à jour l''aspect CLOTURABILITE des charges du locataire. Pour les locations éligibles ( dont le bien dispoe de charges_recuperables ).';


DROP FUNCTION IF EXISTS :env.f_trg_charges_map_lo CASCADE;
CREATE OR REPLACE FUNCTION primmo_bash_dev.f_trg_charges_map_lo()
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
LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER;
COMMENT ON FUNCTION :env.f_trg_charges_map_lo IS 'TRIGGER qui (auto) upload le fichier d''une facture dans un lo;';


DROP FUNCTION IF EXISTS :env.f_trg_locataire_update CASCADE;
CREATE OR REPLACE FUNCTION primmo_bash_dev.f_trg_locataire_update()
RETURNS TRIGGER as $$
 DECLARE
--  
 BEGIN
	if upper( new.periode_occupation ) is not null then

		if upper( new.periode_occupation )::date < current_date then
			new.periode_occupation = daterange( lower( old.periode_occupation ), null, '[)' );
			raise exception 'La date rentrée est antérieure à la date courante';
			-- new.note='1 -LOGIC OK --------------------------------' || upper( new.periode_occupation ) || '----' || current_date || '----' ;
		end if;

	else

		new.periode_occupation = daterange( lower( old.periode_occupation ), null, '[)' );
		-- new.note='2 - LOGIC KO ########################################';
	end if;

		return new;


 END
$$ 
LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER;
COMMENT ON FUNCTION :env.f_trg_locataire_update IS 'TODO ';


DROP FUNCTION IF EXISTS primmo_bash_dev.f_trg_location_insert;
CREATE OR REPLACE FUNCTION primmo_bash_dev.f_trg_location_insert()
RETURNS TRIGGER as $$
 DECLARE
	fk text;
 BEGIN
	 fk=( SELECT ROLE FROM personas WHERE id = NEW.fk_personas );

	 IF fk <> 'locataire' then
	 	raise exception 'Le rôle du personas enregistré dans la table location doit être de type ''locataire'' . ';
	 END IF;

	return new;
END
$$ 
LANGUAGE plpgsql SET search_path TO primmo_bash_dev,public SECURITY DEFINER;
COMMENT ON FUNCTION primmo_bash_dev.f_trg_location_insert IS 'on s''assure que le app_role du personas de la table location ( fk_personas ) soit bien ''locataire''. ';


DROP FUNCTION IF EXISTS primmo_bash_dev.f_trg_personas_map_primmo_hub_account;
CREATE OR REPLACE FUNCTION primmo_bash_dev.f_trg_personas_map_primmo_hub_account()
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
LANGUAGE plpgsql SET search_path TO primmo_bash_dev,public SECURITY DEFINER;
COMMENT ON FUNCTION primmo_bash_dev.f_trg_personas_map_primmo_hub_account IS 'Si le role est locataire, créer un compte dans la base de données primmo_hub. Logique User Mapping au niveau applicatif.';


DROP FUNCTION IF EXISTS primmo_bash_dev.f_trg_location_tiers_insert cascade;
CREATE OR REPLACE FUNCTION primmo_bash_dev.f_trg_location_tiers_insert()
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
LANGUAGE plpgsql SET search_path TO primmo_bash_dev,public SECURITY DEFINER;
COMMENT ON FUNCTION primmo_bash_dev.f_trg_location_insert IS 'on s''assure que le app_role du personas de la table location ( fk_personas ) soit bien ''locataire''. ';


DROP FUNCTION IF EXISTS primmo_bash_dev.f_trg_gestionnaire_actif_insert_or_update cascade;
CREATE OR REPLACE FUNCTION primmo_bash_dev.f_trg_gestionnaire_actif_insert_or_update()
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
LANGUAGE plpgsql SET search_path TO primmo_bash_dev,public SECURITY DEFINER;
COMMENT ON FUNCTION primmo_bash_dev.f_trg_gestionnaire_actif_insert_or_update IS 'on s''assure que le app_role du personas de la table  ( f_trg_gestionnaire_actif_insert_or_update ) soit bien ''gestionnaire''. ';
--
--
-- TRIGGER CREATION
--
--	TABLE : charges

DROP TRIGGER IF EXISTS trg_charges_insert_verifier_adjacence ON primmo_bash_dev.charges;
CREATE OR REPLACE TRIGGER trg_charges_insert_verifier_adjacence 
BEFORE INSERT ON :env.charges
FOR EACH ROW EXECUTE FUNCTION :env.f_trg_charges_insert_verifier_adjacence();


DROP TRIGGER IF EXISTS trg_charges_insert_update_cloturabilite_charges_locatation ON primmo_bash_dev.charges;
CREATE OR REPLACE TRIGGER trg_charges_insert_update_cloturabilite_charges_locatation 
BEFORE INSERT ON :env.charges
FOR EACH ROW EXECUTE FUNCTION :env.f_trg_charges_insert_update_cloturabilite_charges_locatation();
-- will call :
  -- primmo_bash_dev_est_cloturable
  -- do th e cloture

DROP TRIGGER IF EXISTS trg_charges_lo_insert ON primmo_bash_dev.charges;
CREATE OR REPLACE TRIGGER trg_charges_lo_insert 
BEFORE INSERT ON :env.charges
FOR EACH ROW EXECUTE FUNCTION :env.f_trg_charges_map_lo();


--	TABLE : location
DROP TRIGGER IF EXISTS trg_location_insert ON primmo_bash_dev.location;
CREATE OR REPLACE TRIGGER trg_location_insert 
BEFORE INSERT ON primmo_bash_dev.location
FOR EACH ROW EXECUTE FUNCTION primmo_bash_dev.f_trg_location_insert();

DROP TRIGGER IF EXISTS trg_location_tiers_insert ON primmo_bash_dev.location_tiers;
CREATE OR REPLACE TRIGGER trg_location_tiers_insert 
BEFORE INSERT ON primmo_bash_dev.location_tiers
FOR EACH ROW EXECUTE FUNCTION primmo_bash_dev.f_trg_location_tiers_insert();


--	TABLE : personas
/*
DROP TRIGGER IF EXISTS trg_personas_create_primmo_hub_account ON primmo_bash_dev.personas;
CREATE OR REPLACE TRIGGER trg_personas_map_primmo_hub_account 
AFTER INSERT or update ON primmo_bash_dev.personas
FOR EACH ROW EXECUTE FUNCTION primmo_bash_dev.f_trg_personas_map_primmo_hub_account ();
*/

--	TABLE : gestionnaire_actif
DROP TRIGGER IF EXISTS trg_location_tiers_insert ON primmo_bash_dev.location_tiers;
	CREATE OR REPLACE TRIGGER trg_gestionnaire_actif_insert_or_update
	BEFORE INSERT or update ON primmo_bash_dev.gestionnaire_actif
	FOR EACH ROW EXECUTE FUNCTION primmo_bash_dev.f_trg_gestionnaire_actif_insert_or_update();

\q
