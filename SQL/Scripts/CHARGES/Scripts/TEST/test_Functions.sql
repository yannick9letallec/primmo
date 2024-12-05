set search_path to 'test';

/*
 * les charges peuvent etre estimatives et/ou réelles ... Faux PB
 */
TABLE charges;
	INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES 
    ( 1, '2024-11-01', '[2024-10-30,2025-04-30)', 411.57 );
   
CREATE OR REPLACE FUNCTION f_trg_charges_insert()
RETURNS TRIGGER as $$
 DECLARE
   r colocataire%rowtype;
  rid integer;
  periode_charge daterange;
 BEGIN
  raise notice 'FUNCTION : f_trg_charges_insert WKS ! ';
  raise notice 'Type charge : %', NEW.fk_type_charge;
  -- TODO : on vérifie que les dates sont bien adjacentes
 SELECT id, periode INTO rid, periode_charge FROM charges WHERE fk_type_charge = NEW.fk_type_charge AND id != NEW.id ORDER BY id DESC LIMIT 1;

 IF FOUND THEN  
 	IF NOT NEW.periode -|- periode_charge THEN
 	  raise exception 'Last ID : %, nouvel id : %, Périodes non adjacentes ... ancienne : %, nouvelle : %, inexistante : %', rid, NEW.id, periode_charge, NEW.periode, OLD.periode;
 	 ELSE
 	  raise NOTICE 'Periode adjacente ( % ) avec la dernière période ( % ) présédente pour le même type de charges ... Continuation.', NEW.periode, periode_charge;  
 	END IF;
 END IF;

  -- recherche des charges cloturables
  FOR r IN
    select * from colocataire where not est_charge_cloture and not est_charge_cloturable
  LOOP
    -- si date fin bail ...  les charges deviennent cloturables ... et on cherche à les marquer ainsi
    IF upper( r.periode_occupation ) IS NOT NULL THEN
      raise notice 'Fin de bail trouvée : %, %', upper( r.periode_occupation ), r.prenom;
      
      update colocataire set est_charge_cloturable = charges_sont_cloturables( r.id ) where id = r.id;
    END IF;
  END LOOP;
    -- ceci fait, on va lancer la cloture de charge
    -- cette fonctoin s'occupe de cloturer pour les charges pour les locataires / colocataires éligibles.
   perform cloturer_charges();
  -- avec ce resultat, pour chaque colocataire id, on cherche si les charges sont clotirables.
  -- date fin de bail <@ dans chaque periode de facture base
  
  
  -- pour chaque nouvelle charge insérée 
   
   RETURN NEW;
 END
$$ 
LANGUAGE plpgsql 
SET search_path TO 'test' 
SECURITY DEFINER;


CREATE OR REPLACE FUNCTION verifier_regularisation_existe( locataire_id integer )
RETURNS boolean AS
$$
 declare
   regularisation_existe boolean;
 begin
   select exists( select count(*) from regularisation where fk_colocataire = locataire_id having count(*) > 0 ) into regularisation_existe;
    raise notice 'regularisation_existe : %', regularisation_existe;
   return regularisation_existe;
 end
$$
LANGUAGE plpgsql
PARALLEL SAFE
SET search_path TO 'test'
SECURITY DEFINER;


CREATE OR REPLACE
FUNCTION verifier_charges_sont_adjacentes()
RETURNS boolean AS
$$
 DECLARE
   
 BEGIN
     RAISE NOTICE 'FUNCTION : verifier_charges_sont_adjacentes WKS !';

RETURN TRUE;
END
$$
LANGUAGE plpgsql
PARALLEL SAFE
SET
search_path TO 'test'
SECURITY DEFINER;
 

CREATE OR REPLACE FUNCTION date_fin_bail( locataire_id integer )
RETURNS date AS
$$
 declare
   date_fin_bail date;
 begin
  -- cf pg function upper_inf() ..... like infinity
   select upper( periode_occupation ) INTO date_fin_bail from colocataire where id = locataire_id;
   
   return date_fin_bail;
 end
$$
LANGUAGE plpgsql
SET search_path TO 'test'
SECURITY DEFINER;



-- SSI on a une date de fin de bail pour un locataire donné
-- VRAI, si à la date de fin de bail, toutes les factures sont présentes
-- FAUX sinon
CREATE OR REPLACE FUNCTION charges_sont_cloturables( id_locataire integer )
RETURNS boolean AS
$$
 declare
   cloturable boolean;
   est_cloture boolean;
   date_fin_bail date;
 begin
  
	 SELECT est_charge_cloture INTO est_cloture FROM colocataire AS c WHERE id = id_locataire;
	 raise notice 'FONCTION : Charges sont cloturables';
	 if est_cloture then 
	 	raise exception 'Charges déjà cloturée pour le locataire id : %', id_locataire;
	 end if;
	
  select upper( periode_occupation) into date_fin_bail from colocataire where id = id_locataire;
   
 	raise notice 'Fin de bail : %', date_fin_bail;
   raise notice '%', date_fin_bail; 
   
  -- la date de fin de bail doit etre incluse dans au moins une période, pour tout type de factures ;
  if date_fin_bail is not null and ( 
    select exists( 
      select count(*) from charges 
      where date_fin_bail::date <@ periode::daterange 
        and fk_type_charge IN ( 1, 2, 3 )
      having count(*) = 3 )
   ) 
      
    then return true;
    else return false;
  end if;
    
 end
$$
STABLE
LANGUAGE plpgsql
SET search_path TO 'test'
SECURITY DEFINER;

select charges_sont_cloturables( 2 );


CREATE OR REPLACE FUNCTION cloturer_charges( )
RETURNS void AS
$$
 declare
  r colocataire%rowtype;
 begin
  raise notice 'F :: CLOTURER CHARGES'; 
  
  /* 
  for r in
    select upper( periode_occupation ) from colocataire where est_charge_cloturable and not est_charge_cloture
    LOOP
      raise notice 'CLOTURER EN COURS POUR : %', r.id;   
    END LOOP;
    */
   
  -- la date de fin de bail doit etre incluse dans au moins une période, pour tout type de factures ;
 end
$$
STABLE
LANGUAGE plpgsql
SET search_path TO 'test'
SECURITY DEFINER;

/*
 * Pertinentes si : 
 * 		sont cloturables
 * 		ou
 * 		si regul existe ;
 * 			de nouvelles factures sont dispo
 * 		sinon
 * 			des factures existent, qui sont ultérieurs à la date de début de bail 
 */
select daterange( min( lower( periode ) ), max( upper( periode ) ) ) from charges where EST_FRACTIONNABLE;
SELECT '2025-01-01'::date > '2024-11-30'::date;
TABLE colocataire;
TABLE charges;
TABLE regularisation;
TABLE ligne_regularisation;
select test.charges_sont_cloturables( 2 );
select test.regularisation_est_pertinente( 2 );
SELECT EXISTS ( SELECT id FROM colocataire AS c WHERE id = 1 );
CREATE OR REPLACE FUNCTION test.regularisation_est_pertinente( id_locataire integer, date_regul text default now() )
RETURNS boolean AS
$$
 declare
 	c integer;
 	r record;
 	locataire_existe boolean;
   	est_pertinent boolean = false;
   	core_charges decimal;
	est_cloture boolean;
    id_regul integer;
   	date_regul_old date;
	date_debut_bail date;
	date_fin_bail date;
	periode_locataire_a_recouvrir daterange; 
	periode_charges daterange;
 BEGIN
	 RAISE notice 'FONCTION : Charges sont pertinentes.';
	
	 SELECT EXISTS ( SELECT id FROM colocataire AS c WHERE id = id_locataire ) INTO locataire_existe ;
	 IF NOT locataire_existe THEN 
	 	RAISE EXCEPTION 'Le locataire demandé n''existe pas  ...';
	 END IF;
	
	 SELECT est_charge_cloture INTO est_cloture FROM colocataire AS c WHERE id = id_locataire;
	 if est_cloture then 
	 	return false;
	 end if;
	
	 if charges_sont_cloturables( id_locataire) then 
	 	RAISE notice 'Charges cloturables, donc pertinentes.';
	 	return true;
	 end if;
		
	-- selection de la periode la plus élargie possible des charges disponibles
	select daterange( min( lower( periode ) ), max( upper( periode ) ) ) into periode_charges from charges where EST_FRACTIONNABLE;
	
	-- absence de charges
	if upper( periode_charges ) - lower( periode_charges ) is null THEN
		RAISE notice 'Aucunes charges disponibles. Régularisation non pertinente.';
		return false;
	end if;
	

	select max(id) INTO id_regul from TEST.REGULARISATION where FK_COLOCATAIRE = id_locataire;
	IF id_regul IS NOT NULL THEN
		-- contient au moin un type de charge
		-- pour ceux absents remonter dans les regul eventuellement jusqu'au début du bail
		raise notice 'Regularisation trouvée pour le locataire : %', id_locataire; 
		raise notice 'Lancement de l''analyse de la situation  ...';
	
		raise notice 'Retour de la fonction core_charges : %', core_charges;
		RETURN core_charges( id_locataire, 'est_pertinent'  );

	else 
		raise notice 'Regularisation non trouvée pour le locataire : %, date derniere regul : %', id_locataire, date_regul_old;
		raise notice 'Utilisation du début de bail pour la recherche de pertinence : %', date_debut_bail;
	
		-- pas de régul. On cherche des dates de facture supérieures à la date de début de bail du locataire
		select lower( PERIODE_OCCUPATION  ), upper( PERIODE_OCCUPATION  ) into date_debut_bail, date_fin_bail from TEST.COLOCATAIRE C where id = id_locataire ;
	
		periode_locataire_a_recouvrir = daterange( date_debut_bail, date_regul_old::date );		
	
		raise notice 'DEBUG : periode_locataire_a_recouvrir : %, periode_charges : %, est_pertinent : %.', periode_locataire_a_recouvrir, periode_charges, est_pertinent;

		RETURN periode_locataire_a_recouvrir && periode_charges;
	end if;
 end
$$
STABLE
LANGUAGE plpgsql
SET search_path TO 'test'
SECURITY DEFINER;


table TEST.COLOCATAIRE  ;
table TEST.REGULARISATION  ;
select regularisation_est_pertinente( 5 );
select daterange( min( lower( periode ) ), max( upper( periode ) ) ) from charges where EST_FRACTIONNABLE and PERIODE && '[2024-05-01,2024-11-30]';

select daterange( min( lower( periode ) ), max( upper( periode ) ) ) from charges where EST_FRACTIONNABLE;
show log_min_messages;
select COALESCE( '(,)'::daterange ), '[2024-10-26,2024-11-23)';

select upper( '[,)'::daterange) - lower( '[,)'::daterange );



drop function sont_periodes_fusionnables ;

CREATE OR REPLACE FUNCTION sont_periodes_fusionnables( type_facture integer )
RETURNS boolean AS
$$
 declare
   sont_adjacentes boolean = false;
   n integer;
 begin
  
	with p as (
		select unnest( range_agg( periode ) ) from charges group by fk_type_charge having FK_TYPE_CHARGE in ( type_facture )
	) select 
		case when count(*) = 1 then
			true
		else 
			false
		end case
		into sont_adjacentes 
		from p;

   return sont_adjacentes;
 end
$$
LANGUAGE plpgsql
SET search_path TO 'test'
SECURITY DEFINER;

select sont_periodes_adjacentes( 3 );


CREATE OR REPLACE FUNCTION nb_colocataires_present( d date )
RETURNS integer AS
$$
 declare
   nb_colocataires integer;
 begin
   select count(*) INTO nb_colocataires from colocataire where d::date <@ periode_occupation::daterange;
   
  	if nb_colocataires = 0 then
		nb_colocataires = 1;
	end if;
   return nb_colocataires;
 end
$$
LANGUAGE plpgsql
SET search_path TO 'test'
SECURITY DEFINER;


CREATE OR REPLACE FUNCTION lire_derniere_date_regul( locataire_id integer )
RETURNS date AS
$$
 declare
  d date;
 begin
 
  select max( ts_date_regularisation ) into d from regularisation where fk_colocataire = locataire_id;
  
  if d is null then
    raise warning 'Aucune Régularisation trouvée pour le locataire : %', locataire_id;
  end if;
 
  return d;
 end
$$
LANGUAGE plpgsql
SET search_path TO 'test'
SECURITY DEFINER;


DROP FUNCTION IF EXISTS calcul_provisions_payees;


-- TO DO :
  -- TO FACTORIZZ  !
CREATE OR REPLACE FUNCTION test.calcul_provisions_payees ( locataire_id integer, cas integer, d_regul_new text DEFAULT '' )
RETURNS money AS
$$
 declare
  d_regul_old date;
  upper_date text;
  lower_date text;
  m money;
 begin
 
      case 
	    -- 1 - debut_bail ... fin_bail
        when cas = 1 then
          if ( select upper( periode_occupation ) from colocataire where id = locataire_id ) is null then
            raise exception 'CAS 1 : date_fin_bail KO.';
          end if;
          
          select provision_charge_mensuelle * ( extract( years from age ( upper( periode_occupation ), lower( periode_occupation ) ) ) * 12 )
            +
            ( provision_charge_mensuelle * extract( month from age ( upper( periode_occupation ), lower( periode_occupation ) ) ) )
            +
            ( ( provision_charge_mensuelle / 30.5 ) * extract( day from age( upper( periode_occupation ), lower(periode_occupation ) ) ) ) 
          into m
          from colocataire  where id = locataire_id;
          
        -- 2 - debut_bail ... nouvelle date de regul
        when cas = 2 then
          select provision_charge_mensuelle * ( extract( years from age ( d_regul_new::date, lower( periode_occupation ) ) ) * 12 )
            +
            ( provision_charge_mensuelle * extract( month from age ( d_regul_new::date, lower( periode_occupation ) ) ) )
            +
            ( ( provision_charge_mensuelle / 30.5 ) * extract( day from age( d_regul_new::date, lower( periode_occupation ) ) ) ) 
          into m
          from colocataire  where id = locataire_id;
          
        -- 3 - ancienne date de regul ... nouvelle date de regul
        when cas = 3 then
          d_regul_old = lire_derniere_date_regul( locataire_id );
  
         raise notice '%', d_regul_old;
         
          select provision_charge_mensuelle * ( extract( years from age ( d_regul_new::date, d_regul_old::date ) ) * 12 )
            +
            ( provision_charge_mensuelle * extract( month from age ( d_regul_new::date, d_regul_old::date ) ) )
            +
            ( ( provision_charge_mensuelle / 30.5 ) * extract( day from age( d_regul_new::date, d_regul_old::date ) ) ) 
          into m
          from colocataire  where id = locataire_id;
          
        -- 4 - ancienne date de regul ... fin_bail
        when cas = 4 THEN
          d_regul_old = lire_derniere_date_regul( locataire_id );
         
     	   select upper( periode_occupation ) INTO upper_date from colocataire where id = locataire_id;
         
     	  if upper_date is null THEN
         	raise exception 'CAS 4 : date_fin_bail KO.';
         ELSIF d_regul_old > upper_date::date THEN
         	m = 0.00;
         ELSE
	          select provision_charge_mensuelle * ( extract( years from age ( upper( periode_occupation ), d_regul_old::date ) ) * 12 )
	            +
	            ( provision_charge_mensuelle * extract( month from age ( upper( periode_occupation ), d_regul_old::date ) ) )
	            +
	            ( ( provision_charge_mensuelle / 30.5 ) * extract( day from age( upper( periode_occupation ), d_regul_old::date ) ) ) 
	          into m
	          from colocataire  where id = locataire_id;
          end if;
        end case;
       
   return m;
 end
$$
LANGUAGE plpgsql
SET search_path TO 'test'
security DEFINER;


CREATE OR REPLACE FUNCTION apercu_global_encours_de_charge( IN locataire_id integer default null, IN est_forcee boolean DEFAULT false, IN montant integer DEFAULT 0 )
RETURNS money as
$$
	DECLARE 	
	BEGIN 
		-- obtenir un apercu de la situation globale du delta entre l'encours de charges réelles et les charges provisionnées
		-- loop colocataires
			-- calculer les provisions payées par chacun ( suivant les cas, regul ou pas ... fin de bail ou pas )
			-- etat réel des charges 
				-- par type récurrents
				-- par type exceptionnel
		-- pp : additionner les provisions payées
		-- cp : additionner les charges payées
		-- delta : cp - pp
	end
$$
LANGUAGE plpgsql
SET search_path TO 'test'
security DEFINER;


DROP FUNCTION core_charges ( integer, integer[], TEXT, boolean, money );
CREATE OR REPLACE FUNCTION core_charges( IN locataire_id integer, algo_type TEXT, est_reelle boolean DEFAULT TRUE, provision_paye money DEFAULT NULL )
RETURNS boolean AS
$$
	DECLARE
		c integer; -- used by the foreach LOOP
  		r record;
  	  	nb_loc int;
  	   	montant_j money;
  	    montant_ind_j money := 0;
  	    montant_ind_total money := 0;
		regularisation_existe boolean;
		regularisation_est_cloturable boolean;
	 	id_old_regularisation int;
	 	id_new_regularisation int;
	 	date_regul date = now();
	 	date_debut_bail date;
	 	date_fin_bail date;
	 	date_debut_iteration date;
	 	date_fin_iteration date;
	 	date_arret_charge date;
	 	d_current date;
	 	date_max date = null;
	 	periode_charges daterange;
	    total_reel money := 0;
	    total_global money := 0;
	    total_global_ind money := 0;
	    type_charges integer[] = ARRAY[ 1, 2, 3, 4 ];
	BEGIN

	regularisation_est_cloturable = charges_sont_cloturables( locataire_id );
	regularisation_existe := verifier_regularisation_existe( locataire_id );

	select max(id) INTO id_old_regularisation from TEST.REGULARISATION where FK_COLOCATAIRE = locataire_id;
	select lower ( periode_occupation ), upper ( periode_occupation ) INTO date_debut_bail, date_fin_bail from colocataire where id = locataire_id;

	IF algo_type = 'calcul' AND est_reelle THEN 
		insert into regularisation ( fk_colocataire, ts_date_regularisation, total_charges_provisionnees, est_finale) values
		( locataire_id, date_regul, provision_paye, charges_sont_cloturables( locataire_id ) ) returning id into id_new_regularisation;
	
	   	if regularisation_est_cloturable THEN 
	    	raise notice 'Regularisation Cloturables OU Date Fin Bail not null ( non cloturable mais bail terminé ): Date Fin Iteration = date_fin_bail';
	    	date_fin_iteration = date_fin_bail;	
		end if;
			 
	END IF;

	FOREACH c IN ARRAY type_charges
	LOOP
		select daterange( min( lower( periode ) ), max( upper( periode ) ) ) into periode_charges from charges where fk_type_charge = c AND EST_FRACTIONNABLE;
	/*
		IF date_fin_bail IS NOT NULL THEN
			periode_charges = '[ lower( periode_charges ), date_fin_bail ]'::daterange; 
		END IF;*/
	 
		IF algo_type = 'calcul' THEN
			IF NOT regularisation_est_cloturable THEN 
				date_fin_iteration = upper( periode_charges );
				
				IF date_fin_bail IS NOT NULL AND date_fin_bail <@ periode_charges THEN
					date_fin_iteration = date_fin_bail;
				END IF;
			END IF;
		
			IF NOT regularisation_est_cloturable AND date_fin_bail IS NOT NULL THEN 
				date_fin_iteration = date_fin_bail;
			END IF;
		END IF;
		
		IF regularisation_existe THEN 
			raise notice 'Regul Existe : %', id_old_regularisation;
		
			-- si un type de charge est absent
			IF NOT EXISTS ( SELECT fk_type_charge FROM ligne_regularisation WHERE fk_type_charge = c AND fk_regularisation = id_old_regularisation ) THEN 			
				raise notice 'Le type charge : % : est absent de la dernière régularisation : %', c, id_old_regularisation;
				-- on cherche dans les regularisation précédentes
				FOR r IN EXECUTE format( 'SELECT r.id as id_regul, lr.id as id_lr, ( lr.ts_date_arret + INTERVAL ''1 DAY'' ) as date_arret, lr.fk_type_charge as type_charge from regularisation AS r 
					INNER JOIN ligne_regularisation AS lr ON r.id = lr.fk_regularisation 
					WHERE r.fk_colocataire = %s and lr.fk_type_charge = %s
					ORDER BY r.id DESC',  locataire_id, c )
				LOOP 
					raise notice 'REgul ID : %, Type Charge : %, Date arrêt : %', r.id_regul, r.type_charge, r.date_arret;
					RAISE NOTICE 'REGUL : %, Type Charge : %, Date arrêt : %, periode_charges : %', r.id_regul, r.type_charge, r.date_arret, periode_charges;
				
					IF FOUND THEN 
						raise notice 'Type charge : %, trouvé dans une ancienne régularisation : %,  ligne : %', c, r.id_regul, r.id_lr;
						IF  r.date_arret::date <@ periode_charges THEN 
							CASE 
								WHEN algo_type = 'est_pertinent' THEN 
										RETURN true;
								WHEN algo_type = 'calcul' THEN 
										date_debut_iteration = r.date_arret + 1;
							END CASE;
						END IF; 
					ELSE						
							-- maj des dates déterminantes pour l'itération de la période de charge a considérer
						raise notice 'Type charge : %, non trouvé dans aucune régul, recherche sur date de début du bail', c;
						IF  date_debut_bail::date <@ periode_charges THEN 
							CASE 
								WHEN algo_type = 'est_pertinent' THEN 
										RETURN true;
								WHEN algo_type = 'calcul' THEN 
										date_debut_iteration = date_debut_bail;				
							END CASE;
						END IF;
					END IF;
				END LOOP;
				
			ELSE
				raise notice 'Le type charge : % : est présent dans la dernière régularisation : %', c, id_old_regularisation;
			
				SELECT ts_date_arret INTO date_arret_charge FROM ligne_regularisation WHERE fk_type_charge = c AND fk_regularisation = id_old_regularisation;
			
				IF date_arret_charge::date + 1 <@ periode_charges THEN 
					raise notice 'Une nouvelle facture est disponible, sur la période de charge suivante : %', periode_charges;
					CASE 
						WHEN algo_type = 'est_pertinent' THEN 
							IF date_arret_charge::date + 1 < date_fin_bail THEN 
								RETURN TRUE;
							ELSE
								RETURN FALSE;
							END IF;
						WHEN algo_type = 'calcul' THEN
							IF DATE_FIN_BAIL IS NOT NULL AND date_arret_charge = date_fin_bail THEN 
								CONTINUE;
							END IF;
						
							date_debut_iteration = date_arret_charge + 1;
						
							IF date_fin_bail IS NOT NULL THEN 
								date_fin_iteration = date_fin_bail;
							ELSE 
								date_fin_iteration = upper( periode_charges );
							END IF;
					END CASE;
				ELSE
					raise notice 'Pas de nouvelles facture disponible';
					CASE 
						WHEN algo_type = 'est_pertinent' THEN NULL; -- ON doit laisser l'algo avancer
						WHEN algo_type = 'calcul' THEN 
							raise notice 'Ne devrait pas apparaitre !';
							date_debut_iteration = date_debut_bail; -- ne devrait jamais apparaître
					END CASE;
				END IF;			
			END IF;			
		
		ELSE 
			raise notice 'Regul Not Existe';
			date_debut_iteration = date_debut_bail;
		END IF; 
	
	   
	    IF algo_type = 'calcul' THEN
	    	d_current = date_debut_iteration;

	    	<<periode>>
	 		LOOP -- boucle sur la période ( date debut --- date fin )
		    	select nb_colocataires_present( d_current ) into nb_loc;	
		        select montant_journalier into montant_j from charges where d_current::date <@ periode::daterange and fk_type_charge = c;
		       
				--select * from charges where '2024-05-02'::date <@ periode; and fk_type_charge = 1;
		        raise notice 'NB LOCATAIRE : %, montant jour : %', nb_loc, montant_j;
		         
		        if found then      
		          total_reel = total_reel + montant_j;
		          montant_ind_j = montant_j / nb_loc; -- on divise le montant de la charge par le nb de locataires du jour
		          montant_ind_total = montant_ind_total + montant_ind_j;
		          raise notice 'DATE MAX : %', date_max;
		     	  raise notice 'MJ ........ %', montant_j;
		     	  raise notice 'Montant Ind J ........ %', montant_ind_j;
		      	  raise notice 'Montant Ind Total ........ %', montant_ind_total;
		       	  raise notice 'Montant Total Réel ........ %', total_reel;
		     	  raise notice 'TYPE CHARGE : %, DATE courante: %, date debut iter : %, date fin iter : %', c, d_current, date_debut_iteration, date_fin_iteration;
		     	 
			     	 IF d_current = date_fin_iteration THEN
			     	 	raise notice 'd_current = date_fin_iteration';
			     	 	date_max = d_current;
			     	 END IF;
		        else
		          raise notice 'DATE MAX : %', date_max;
		          date_max = d_current;
		          date_fin_iteration = d_current;
		        end if;
		
        		-- si on a une date arret > date debut iteration, on peut ajouter la ligne regul
		        raise notice 'DATE MAX : %', date_max;
				if date_max is not null and date_max >= date_debut_iteration AND total_reel > 0.00::money then
			       		
	       			raise notice 'LIGNE REGUL INSERT';
		       		       		
			        insert into ligne_regularisation( fk_regularisation, fk_type_charge, montant_total, montant_individuel, ts_date_arret ) 
			        values  ( id_new_regularisation, c, total_reel, montant_ind_total, date_max );
	
				end if;
		       
				EXIT periode when d_current = date_fin_iteration;
		        d_current = d_current + 1;
      		END LOOP; -- sur période
 		
      		raise notice 'Type charge : %, Date debut bail : %, Date fin bail : %, Debut Iteration : %, Fin Iteration : %, date courante dans la boucle : %', c, date_debut_bail, date_fin_bail, date_debut_iteration, date_fin_iteration, d_current;   
      
      		total_reel = 0;
		    montant_ind_total = 0;
		    date_max = null;
		   
 		END IF; 
	END LOOP; 

	IF algo_type = 'est_pertinent' THEN
 		-- aucune pertinence trouvée dans la boucle précédente, dédiées aux charges
 		RETURN false;
 	END IF; 

   IF est_reelle THEN 
	  	select sum( montant_total), sum( montant_individuel ) into total_global, total_global_ind from ligne_regularisation where fk_regularisation = id_new_regularisation;
	  
		--montant_regul = total_global - total_global_ind;
		update regularisation set 
		 	total_charges_reelles_individuelles = total_global_ind,
			total_charges_reelles_globalles = total_global
	  	where id = id_new_regularisation;
  END IF;
    
  	 	raise notice 'TOTAL GLOBAL: %', total_global; 
  		raise notice 'TOTAL GLOBAL INDIVIDUALISE : %', total_global_ind; 
  		raise notice 'PROVISION REGLEE : %', provision_paye;
  	
    RETURN TRUE;
	END
$$
LANGUAGE plpgsql
SET search_path TO 'test'
security DEFINER;


DROP FUNCTION  appel_de_charge;
CREATE OR REPLACE FUNCTION appel_de_charge( IN locataire_id integer default null, IN est_forcee boolean DEFAULT false, IN montant integer DEFAULT 0, est_reelle boolean DEFAULT true )
RETURNS money AS
$$
 declare
  id_new_regularisation int;
  id_old_regularisation int;
  regularisation_existe boolean;
  date_derniere_regularisation date;
  regularisation_est_finale boolean := false;
  regularisation_est_cloturable boolean := true;
  date_debut_bail date;
  date_fin_bail date;
  date_regul date;
  total_ind money := 0;
  montant_regul money := 0;
  cas_calcul_provision integer;
  provision_paye money;
  est_finale boolean;
  est_cloture boolean;
 begin
	 -- EXCLUSIONS ...
	select EST_CHARGE_CLOTURE into est_cloture from TEST.COLOCATAIRE C where id = locataire_id;
	if est_cloture then
		raise exception 'END - CHARGES COLTUREES. LOCATAIRE : %', locataire_id;
	end if;

	if not est_forcee and not regularisation_est_pertinente( locataire_id ) then
		raise exception 'ARRET SCRIPT : Pas de nouvelles charges à impacter au locataire : %', locataire_id;
	end if;
	--
 	date_regul = now();
   
  	regularisation_est_cloturable = charges_sont_cloturables( locataire_id );
 	raise notice 'Regularisation Est Cloturables : %', regularisation_est_cloturable;
 
	  if regularisation_est_cloturable then
		UPDATE colocataire set est_charge_cloturable = regularisation_est_cloturable where id = locataire_id;
	  end if;
 
  regularisation_existe := verifier_regularisation_existe( locataire_id );
    
  select lower ( periode_occupation ) INTO date_debut_bail from colocataire where id = locataire_id;
  select upper ( periode_occupation ) INTO date_fin_bail from colocataire where id = locataire_id;  
  select max( ts_date_regularisation ) into date_derniere_regularisation from regularisation where fk_colocataire = locataire_id; 
  --select count(*) INTO regularisation_existe from regularisation where fk_colocataire = locataire_id;
  
  if not regularisation_existe then

   if regularisation_est_cloturable then
    	raise notice 'Regularisation Non Trouvee & Charges Cloturables';
	    cas_calcul_provision = 1; 
  	else
    	raise notice 'Regularisation Non Trouvee & Charges Non Cloturables';
	    cas_calcul_provision = 2;    
	end if;
	
  else -- regularisation existe 
  	select max(id) INTO id_old_regularisation from TEST.REGULARISATION where FK_COLOCATAIRE = locataire_id;
  
  	if regularisation_est_cloturable then
    	raise notice 'Regularisation Trouvee & Charges Cloturables';
	    cas_calcul_provision = 4;
  	else
  		raise notice 'Regularisation Trouvee & Charges Non Cloturables'; 
	    cas_calcul_provision = 3;
	end if;
  end if;
  
  provision_paye = calcul_provisions_payees( locataire_id, cas_calcul_provision, date_regul::text );
  raise notice 'Cas : %. Provisions Payées : %', cas_calcul_provision, provision_paye; 


   -- possible à tout moment du bail ( fin / cours de bail )
  if est_forcee then
    -- crée la régul sans autre calcul.
    -- TODO : 2 types arbitraire et basée sur moyenne

    -- pas cloturable
    if date_fin_bail is not null then
    	raise notice 'CLOTURABLE- Forçage régularisation pour bail en cours : %', date_fin_bail;
		est_finale = true;
      -- WORK Here ! -- montant not null ! -- insert into regularisation () values ();
    else
      raise notice 'NON CLOTURABLE - Forçage régularisation pour bail en cours : %', date_fin_bail;
     est_finale = false;
    end if; 
   
   IF est_reelle THEN 
		INSERT INTO regularisation ( fk_colocataire, ts_date_regularisation, total_charges_provisionnees, total_charges_reelles_individuelles, est_finale, est_forcee, note ) 
		VALUES 
		( locataire_id, date_regul, calcul_provisions_payees( locataire_id, cas_calcul_provision, date_regul::text ), montant, est_finale, true, '' );
	END IF;
	-- else insert into view ... estimates will always run run real data ( computed regularisation ) 

	return montant;
  end if;
 
 
	-- pas de sortie anticipée, cas d'anulation fonctionnelle purgés ... on peut créer la régul
	-- crea REGUL
	-- on crée la régularisation temporaire / manque : total_charges_reelles / total_global_ind

	-- core_charge = fonction en tronc commun avec est_pertinente
  	PERFORM core_charges( locataire_id, 'calcul', TRUE, provision_paye  );

 	-- TODO : recherche de type de charges exceptionnelles
 
  if regularisation_est_cloturable then
	UPDATE colocataire set est_charge_cloture = true where id = locataire_id;
  end IF;
 
 	-- SELECT value INTO id_regul FROM kv_table WHERE  
  select credit_bailleur_sur_provision into montant_regul from regularisation where FK_COLOCATAIRE = locataire_id ORDER BY id DESC LIMIT 1;

  raise notice 'A REGLER : %', montant_regul;
   
  return montant_regul;
end
$$
LANGUAGE plpgsql VOLATILE
SET search_path TO 'test'
SECURITY DEFINER;


truncate test.regularisation cascade;
truncate test.ligne_regularisation cascade;
truncate test.charges cascade;
truncate test.colocataire cascade;

table test.regularisation ;
table test.ligne_regularisation;
table test.charges;
table test.colocataire;

select verifier_regularisation_existe( 5 );
select calcul_provisions_payees( 1, 2, date( now() )::text );
select charges_sont_cloturables( 2 );
select lire_derniere_date_regul( 2 );
select date_fin_bail ( 2 );
select nb_colocataires_present( '2024-05-25' );
select appel_de_charge( 1, true, 1200 );
select appel_de_charge( 5, true, 1200 );
select test.regularisation_est_pertinente( 2 );
select test.appel_de_charge( 6 );

SELECT (143.33/2.49);

SELECT upper( periode ) FROM charges WHERE fk_type_charge = 1;


		SELECT ts_date_arret FROM ligne_regularisation AS lr 
		WHERE fk_regularisation = (
			SELECT max( id ) FROM regularisation WHERE fk_colocataire = 5
		) AND fk_type_charge = 3;


select exists( select count(*) as c from regularisation where fk_colocataire = 1 having count(*) > 0);

select ( sum( montant_total) - sum( montant_individuel ) ), sum( montant_total ) from ligne_regularisation where fk_regularisation = 56;

 select montant_journalier from charges where '2024-02-25'::date <@ periode::daterange and fk_type_charge = 1;


-- WIP RANGES
select '[2022-10-04,2023-08-22)'::daterange + '[2023-07-22,2024-05-01)'::daterange;
select '[2022-10-04,2023-08-22)'::daterange -|- '[2023-08-25,2024-05-01)'::daterange;
select '[2022-10-04,2023-08-22)'::daterange @> '[2022-10-22,2022-10-29)'::daterange;
select '[2022-10-04,2023-08-22)'::daterange && '[2023-08-20,2024-05-01)'::daterange;
select '[2022-10-04,2023-08-22)'::daterange << '[2023-07-22,2024-05-01)'::daterange;

select  '[2022-02-04,2022-02-16)'::daterange &< '[2022-02-08,2022-02-15)'::daterange;

and '[2022-02-05,2022-02-08)'::daterange -|- '[2022-02-08,2022-02-15)'::daterange

select '[2022-02-05,2022-02-08)'::daterange && '[2022-01-15,2022-02-15)'::daterange;
select '[2022-01-05,2022-01-15)'::daterange -|- '[2022-01-15,2022-02-15)'::daterange;
select not '[2022-02-05,2022-02-08)'::daterange -|- '[2022-01-15,2022-02-15)'::daterange;

select '2022-10-01'::date <@ '[2022-10-04,2023-04-22)'::daterange;


select daterange( min( lower( periode ) ), max( upper( periode ) ) ) from charges where EST_FRACTIONNABLE and lower( PERIODE ) < '2024-02-05'; -- [2024-07-04,2024-08-04)
--( cte from previous)
do
$$ 
	declare 
		p daterange;
		r text;
	begin
	
		select daterange(  min( lower( periode ) ), max( upper( periode ) ) ) into p from charges where EST_FRACTIONNABLE and lower( PERIODE ) < '2024-02-05';
		
		select extract( days from age( upper( p ), lower( p ) ) ) into r;
		raise notice '%', r; 
	end
	$$
LANGUAGE plpgsql;

select range_agg( periode) from TEST.CHARGES C group by FK_TYPE_CHARGE;   = 2 order by periode asc;

select f, count(*) from ( select fk_type_charge as f, unnest( range_agg( periode )) from TEST.CHARGES ) c group by fk_type_charge  ;	

select fk_type_charge as f, unnest( range_agg( periode )) from TEST.CHARGES c group by fk_type_charge;

select count(*) from ( select unnest( range_agg( '{[2024-01-01,2024-01-31],[2024-02-02,2024-02-15)}'::datemultirange ))) a;

select * from (;

with p as (
	select unnest( range_agg( periode ) ) from charges group by fk_type_charge having FK_TYPE_CHARGE in ( 2 )
) select count(*) from p;

select unnest( range_agg( periode ) ) from charges group by fk_type_charge having FK_TYPE_CHARGE in ( 1)

show all;
/*
 * -- TEST Function : calcul_provisions_payees';
-- TEST case 1 : should succeed ...
select calcul_provisions_payees( 2, 1 );
select calcul_provisions_payees( 2, 2 );
select calcul_provisions_payees( 2, 3 );
select calcul_provisions_payees( 2, 4 );

-- TEST case 1 : should fail ...
select calcul_provisions_payees( 8, 1 );

select calcul_provisions_payees( 3, 4 );

select lire_derniere_date_regul( 6 );
*/

SELECT * from regularisation AS r 
INNER JOIN ligne_regularisation AS lr ON r.id = lr.fk_regularisation 
WHERE r.fk_colocataire = 5
ORDER BY r.id DESC;  /* non-recursive statement */

INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 1, '2024-10-15', '[2024-09-30,2024-11-11)', 1225.87 );

reset search_path;

