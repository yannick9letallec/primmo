/* FONCTIONS REGULARISATION */
/*
 * TODO :
 * 	
 * LISTE :
 * 
 * 		regularisation_est_presente
 * 		regularisations_pertinentes
 * 		regularisation_est_pertinente
 * 		lire_derniere_date_regul
 * 		regularisation_lister
 * 		location_lire_lignes_regularisations
 * 		regularisation_precondition_calcul
 * 		regularisation_creer
 * 		regularisation_moteur_de_calcul
 * 		regularisation_date_ideale_cloture
 *  		
 */
DROP FUNCTION IF EXISTS regularisation_est_presente;
CREATE OR REPLACE FUNCTION regularisation_est_presente( location_id integer )
RETURNS boolean AS
$$
 declare
   regularisation_existe boolean;
 begin
	RAISE notice 'FONCTION : regularisation_est_presente.';

	select exists( select count(*) from regularisation where fk_location = location_id having count(*) > 0 ) into regularisation_existe;
	raise notice 'regularisation_existe : %', regularisation_existe;
   
	return regularisation_existe;
 end
$$
LANGUAGE plpgsql PARALLEL SAFE SET search_path TO primmo_bash_dev SECURITY DEFINER;


/*
 * Recherche et information des locataire pour qui une régularisation est pertinente
 */
DROP FUNCTION IF EXISTS regularisations_pertinentes;
CREATE OR REPLACE FUNCTION regularisations_pertinentes()
RETURNS boolean AS
$$
 declare
 begin
	
 end
$$
LANGUAGE plpgsql PARALLEL SAFE SET search_path TO primmo_bash_dev SECURITY DEFINER;

/*
 * Pertinentes si : 
 * 		sont cloturables
 * 		ou
 * 		si regul existe ;
 * 			de nouvelles factures sont dispo
 * 		sinon
 * 			des factures existent, qui sont ultérieurs à la date de début de bail 
 */
DROP FUNCTION IF EXISTS regularisation_est_pertinente;
CREATE OR REPLACE FUNCTION regularisation_est_pertinente( id_location integer, date_regul text default now() )
RETURNS boolean AS
$$
 declare
	tab_char text = E'\t';
 	location_existe boolean;
   	est_pertinent boolean = false;
	est_cloture boolean;
    id_regul integer;
	date_debut_bail date;
	date_fin_bail date;
	periode_location_a_recouvrir daterange; 
	periode_charges daterange;
	bien_id int;
 BEGIN
	 RAISE notice 'FONCTION : Charges Sont Pertinentes.';
	 bien_id = ( SELECT
					b.id
				FROM
					bien b
				INNER JOIN actif a ON
					b.id = a.fk_bien
				INNER JOIN LOCATION l ON
					l.fk_actif = a.id
				WHERE
					l.id = id_location );
					

	-- PRECONDITIONS & SORTIES
	 SELECT EXISTS ( SELECT id FROM location WHERE id = id_location ) INTO location_existe ;
	 IF NOT location_existe THEN 
	 	RAISE EXCEPTION '% [ KO ] - Location demandée inexistante.', tab_char;
	 END IF;
	
	 est_cloture = ( SELECT est_charge_cloture FROM location WHERE id = id_location );
	 if est_cloture then 
	 	return false;
	 end if;
	
	 if charges_sont_cloturables( id_location) then 
	 	RAISE notice '% Charges cloturables, donc pertinentes.', tab_char;
	 	return true;
	 end if;

	
	-- selection de la periode la plus élargie possible des charges disponibles
	periode_charges  = ( select daterange( min( lower( periode ) ), max( upper( periode ) ) ) from charges c inner join bien b on b.id = c.fk_bien where b.id = bien_id );
	
	-- absence de charges
	-- if upper( periode_charges ) - lower( periode_charges ) is null THEN
	if ( upper( periode_charges ) is null AND lower( periode_charges ) is null ) OR ( isempty( periode_charges ) ) THEN
		RAISE notice '% Aucunes charges disponibles. Régularisation non pertinente.', tab_char;
		return false;
	end if;

	-- cas : aucune charge : le daterange n'est pas considéré empty ( isempty returns false ). isempty() returns true when lower = upper and not included ... so same day
	if ( upper( periode_charges ) is null AND lower( periode_charges ) is null ) then 
		periode_charges = daterange( '1900-01-01', '1900-01-01', '[)' );
	end if;
	
	id_regul = ( select max(id) from REGULARISATION where FK_LOCATION = id_location );
	IF id_regul IS NOT NULL THEN
		-- contient au moin un type de charge
		-- pour ceux absents remonter dans les regul eventuellement jusqu'au début du bail
		raise notice '% Regularisation trouvée pour la location : %', id_location, tab_char; 
		raise notice '% Lancement de l''analyse de la situation : Appel de la fonction  regularisation_moteur_de_calcul...', tab_char;
	
		RETURN regularisation_moteur_de_calcul( id_location, 'est_pertinent' );
	else  
		-- pas de régul. On cherche des dates de facture supérieures à la date de début de bail du locataire
		date_debut_bail = ( select lower( PERIODE_OCCUPATION ) from LOCATION where id = id_location );

		raise notice '% Regularisation non trouvée pour la location : %', id_location, tab_char;
		raise notice '% Utilisation du début de bail pour la recherche de pertinence : %', date_debut_bail, tab_char;
	
		date_fin_bail = date_fin_bail( id_location );

		if date_fin_bail is not null then
			periode_location_a_recouvrir = daterange( date_debut_bail, date_fin_bail );
		else					
			periode_location_a_recouvrir = daterange( date_debut_bail, current_date );
		end if;

		est_pertinent = periode_location_a_recouvrir && periode_charges;
		raise notice '% periode_location_a_recouvrir : %, periode_charges : %, est_pertinent : %.', periode_location_a_recouvrir, periode_charges, est_pertinent, tab_char;

		RETURN est_pertinent;
	end if;
 end 
$$
STABLE LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER;


DROP FUNCTION IF EXISTS lire_derniere_date_regul( int );
CREATE OR REPLACE FUNCTION lire_derniere_date_regul( location_id integer )
RETURNS date AS
$$
 declare
  d date;
 begin
 	raise notice 'FONCTION : lire_derniere_date_regul';

  d = ( select max( ts_date_regularisation ) from regularisation where fk_location = location_id );
  
  if d is null then
    raise warning 'Aucune Régularisation trouvée pour la location : %', location_id;
  end if;
 
  return d;
 end
$$
LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER STABLE;


DROP FUNCTION IF EXISTS regularisation_lister( int ) RESTRICT;
CREATE OR REPLACE FUNCTION regularisation_lister( id_bien int )
RETURNS TABLE
( id int, bien_actif text, locataire text, date_regul date, credit_bailleur money, montant_reel_demande money, charges_provisionnees_a_date money, total_individuel money, total_global money, est_soldee boolean )
AS $$
	SELECT
		r.id as regul_id,
		concat( b.label, ' / ', a.label ),
		concat( p.nom, ' - ', p.prenom ),
		r.ts_date_regularisation::date,
		r.credit_bailleur_sur_provision::money,
		r.montant_reel_demande::money,
		r.total_charges_provisionnees::money,
		r.total_charges_reelles_individuelles::money,
		r.total_charges_reelles_globalles::money,
		r.est_soldee
	FROM
		regularisation r
	INNER JOIN location l ON l.id = r.fk_location
	INNER JOIN personas p ON p.id = l.fk_personas
	INNER JOIN actif a ON a.id = l.fk_actif
	INNER JOIN bien b ON b.id = a.fk_bien
	WHERE b.id = id_bien;
$$ 
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER stable;
-- SELECT * FROM primmo_bash_dev.regularisation_lister( 1 )


DROP FUNCTION IF EXISTS location_lire_lignes_regularisations( int ) RESTRICT;
CREATE OR REPLACE FUNCTION location_lire_lignes_regularisations( id_regularisation int )
RETURNS table( id int, type_charge_label text, type_ligne_regul_label text, total money, total_individuel money, date_arret date, note text )
AS $$
		select
			l.id,
			tc.label as type_charge,
			lrt.label as type_ligne_regul,
			l.montant_total::money,
			l.montant_individuel::money,
			l.ts_date_arret::date,
			l.note
		from ligne_regularisation l 
		inner join regularisation r on r.id = l.fk_regularisation
		inner join type_charge tc on tc.id = l.fk_type_charge
		inner join ligne_regularisation_type lrt on lrt.id = l.fk_ligne_regularisation_type
		where r.id = id_regularisation;
$$ 
LANGUAGE sql SET search_path TO primmo_bash_dev SECURITY DEFINER IMMUTABLE;
-- SELECT * FROM primmo_bash_dev.location_lire_lignes_regularisations( 1 )


DROP FUNCTION IF EXISTS regularisation_precondition_calcul( int );
CREATE OR REPLACE FUNCTION regularisation_precondition_calcul( IN location_id integer )
RETURNS boolean AS
$$
 begin
	raise notice 'FONCTION : regularisation_precondition_calcul ( commune a un appel de charge réel / fictif ).';

	if charges_sont_cloturees( location_id ) then
		raise notice 'CHARGES DEJA CLOTUREES. location : %', location_id; 
		return false;
	end if;

	if not regularisation_est_pertinente( location_id ) then
		raise notice 'Pas de nouvelles charges à impacter au location : %', location_id; 
		return false;
	end if;

	return true;
 end
$$
LANGUAGE plpgsql VOLATILE SET search_path TO primmo_bash_dev SECURITY DEFINER;
-- SELECT primmo_bash_dev.regularisation_precondition_calcul( 7 );


DROP TYPE IF EXISTS regularisation_out_type CASCADE;
CREATE TYPE regularisation_out_type AS (
    msg TEXT,
    value numeric
);
/*
DROP FUNCTION IF EXISTS regularisation_apercu_situation_location( int );
CREATE OR REPLACE FUNCTION regularisation_apercu_situation_location( IN location_id integer )
RETURNS :env.regularisation_out_type AS
$$
 declare
 begin
	raise notice 'FONCTION : regularisation_apercu_situation_location';
end
$$
LANGUAGE plpgsql VOLATILE SET search_path TO 'primmo_bash_dev' SECURITY DEFINER;
*/



/*
 * PROXY FUNCTION : Pre Hook pour regularisation_moteur_de_calcul
 */
DROP FUNCTION IF EXISTS regularisation_creer( int );
CREATE OR REPLACE FUNCTION regularisation_creer( IN location_id integer  )
RETURNS regularisation_out_type AS
$$
 declare
  montant_regul numeric := 0;
  oResult regularisation_out_type;
 begin
	raise notice 'FONCTION regularisation_creer ( version standart - pas forfait, de moyenne ... ). ';
	-- PRE CONDITIONS & SORTIES ...

	if not regularisation_precondition_calcul( location_id ) then
		oResult.msg = 'KO - Les préconditions pour un appel de charge, réel ou fictif ne sont pas remplies pour le location : ' || location_id || '. ( voir notifications / logs ).';
		oResult.value = null; 
		return oResult;
	end if;
  

  -- regularisation_moteur_de_calcul = fonction en tronc commun avec est_pertinente
  PERFORM regularisation_moteur_de_calcul( location_id, 'calcul' );
  
  montant_regul = ( select credit_bailleur_sur_provision from regularisation where FK_COLOCATAIRE = location_id ORDER BY id DESC LIMIT 1 ); 

  raise notice 'A REGLER : %', montant_regul;
  
  oResult.msg = 'Nouvelle régularisation créee ';
  oResult.value = montant_regul;
  return oResult;
end
$$
LANGUAGE plpgsql VOLATILE SET search_path TO primmo_bash_dev SECURITY DEFINER;


/*
 * algo_type :
 * 		calcul : permet d'adapter le retour de la fonction suivant la fonction d'appel
 * 		pertinence : 
 */
DROP FUNCTION IF EXISTS regularisation_moteur_de_calcul;
CREATE OR REPLACE FUNCTION regularisation_moteur_de_calcul( IN location_id integer, algo_type TEXT, date_appel date DEFAULT current_date )
RETURNS boolean AS
$$
	DECLARE
		c integer; -- charge / used by the foreach LOOP
  		r record;
  		row_count int = 0;
  	  	nb_loc int;
		nb_jour int = 0;
  	   	montant_j numeric;
  	    montant_ind_j numeric := 0;
  	    montant_ind_total numeric := 0;
		provisions_payees numeric;
		regularisation_existe boolean;
		regularisation_est_cloturable boolean;
	 	id_old_regularisation int;
	 	id_new_regularisation int;
		ligne_regularisation_type int = 1;
	 	date_regul date = now();
	 	date_debut_bail date;
	 	date_fin_bail date;
	 	date_debut_iteration date;
	 	date_fin_iteration date;
	 	date_arret_charge date;
	 	d_current date;
	 	date_max date = null;
	 	periode_charges daterange;
	    total_reel numeric := 0;
	    total_global numeric := 0;
	    total_global_ind numeric:= 0;
	    type_charges integer[] = ARRAY[ 1, 2, 3, 8888, 9999, 0000 ]; -- appeler la table de config // ARRAY[ 1, 2, 3, 9999 ];
	BEGIN
	raise notice 'FONCTION : regularisation_moteur_de_calcul';

	regularisation_est_cloturable = charges_sont_cloturables( location_id );
	regularisation_existe := regularisation_est_presente( location_id );

	select lower ( periode_occupation ), upper ( periode_occupation ) INTO date_debut_bail, date_fin_bail from location where id = location_id;

	IF algo_type = 'calcul' THEN 
		provisions_payees = calcul_provisions_payees( location_id, date_appel );

		-- pre insert
		insert into regularisation ( fk_location, ts_date_regularisation, total_charges_provisionnees ) values
		( location_id, date_regul, provisions_payees ) returning id into id_new_regularisation;
	
	   	if regularisation_est_cloturable THEN 
	    	raise notice 'Regularisation Cloturables OU Date Fin Bail not null ( non cloturable mais bail terminé ): Date Fin Iteration = date_fin_bail';
	    	date_fin_iteration = date_fin_bail;	
		end if;
			 
	END IF;

	<<types_charges>>
	FOREACH c IN ARRAY type_charges
	LOOP
		periode_charges = ( select daterange( min( lower( periode ) ), max( upper( periode ) ) ) from charges where fk_type_charge = c );

		/*
		IF date_fin_bail IS NOT NULL THEN
			periode_charges = '[ lower( periode_charges ), date_fin_bail ]'::daterange; 
		END IF;
		*/
	 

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
			id_old_regularisation = ( select max(id) from REGULARISATION where fk_location = location_id );
			raise notice 'Regul Existe : %', id_old_regularisation;
		
			-- si un type de charge est absent
			IF NOT EXISTS ( SELECT fk_type_charge FROM ligne_regularisation WHERE fk_type_charge = c AND fk_regularisation = id_old_regularisation ) THEN 			
				raise notice 'Le type charge : % : est absent de la dernière régularisation : %', c, id_old_regularisation;
				raise notice 'Recherche dans les anciennes régularisations ...';
				-- on cherche dans les regularisation précédentes

				row_count = 0;
				FOR r IN EXECUTE format( '
					SELECT 
						r.id as id_regul, lr.id as id_lr, ( lr.ts_date_arret + INTERVAL ''1 DAY'' ) as date_arret, lr.fk_type_charge as type_charge 
					from regularisation AS r 
					INNER JOIN ligne_regularisation AS lr ON r.id = lr.fk_regularisation 
					WHERE r.fk_location = %s and lr.fk_type_charge = %s
					ORDER BY r.id DESC',  location_id, c )
				LOOP 
					--RAISE NOTICE 'REGUL ID : %, Type Charge : %, Date arrêt : %, periode_charges : %', r.id_regul, r.type_charge, r.date_arret, periode_charges;
					raise notice 'Type charge : %, trouvé dans une ancienne régularisation : %,  ligne : %', c, r.id_regul, r.id_lr;
				
					row_count = row_count + 1;
				
					IF date_fin_bail IS NULL THEN
						raise notice 'Bail en cours ...';
						IF  r.date_arret::date + 1 <@ periode_charges THEN
							raise notice 'L apériode du type charge inclus la deernière  date arret du type charge + 1  ...';
							CASE 
								WHEN algo_type = 'pertinence' THEN 
										RETURN TRUE;
								WHEN algo_type = 'calcul' THEN 
										date_debut_iteration = r.date_arret::date + 1;
								else
									null;
							END CASE;
						END IF; 
					ELSE
						raise notice 'Bail terminé ...';
						IF  r.date_arret::date + 1 <@ periode_charges AND r.date_arret::date + 1 < date_fin_bail THEN 
							raise notice 'La dernière date d arret du type charge + 1 jour précède la fin du bail et est incluse dans la période élargie du type charge  ...';						
							CASE 
								WHEN algo_type = 'pertinence' THEN 
										RETURN TRUE;
								WHEN algo_type = 'calcul' THEN 
										date_debut_iteration = r.date_arret::date + 1;
								else
									null;
							END CASE;
						ELSE
							raise notice 'La date arret de la période élargie de validité du type de charge est postérieure à la date de fin de bail. RAF  ';
							continue types_charges;
						END IF; 
					END IF; 	
				END LOOP;
							
				-- absence totale du type de charge dans les régularisations précédentes
				IF row_count = 0 THEN
 
					raise notice 'Aucune régularisation n''intègre ce type de charge';
					raise notice 'Type charge : %, non trouvé dans aucune régul, recherche sur date de début du bail. Periode charge : , %', c, periode_charges;
			
					IF lower_inf( periode_charges ) OR upper_inf( periode_charges ) THEN
							CASE 
								WHEN algo_type = 'pertinence' THEN
									CONTINUE;
								WHEN algo_type = 'calcul' THEN
									date_debut_iteration = date_debut_bail;	
								else
									null;									
							END CASE;
					ELSE 
						IF  date_debut_bail::date <@ periode_charges THEN 
							CASE 
								WHEN algo_type = 'pertinence' THEN
									RETURN TRUE;
								WHEN algo_type = 'calcul' THEN
									date_debut_iteration = date_debut_bail;										
								else
									null;
							END CASE;
						END IF;
					END IF;					
				END IF;

			ELSE
				raise notice 'Le type charge : % : est présent dans la dernière régularisation : %', c, id_old_regularisation;
			
				SELECT ts_date_arret INTO date_arret_charge FROM ligne_regularisation WHERE fk_type_charge = c AND fk_regularisation = id_old_regularisation;
			
				IF date_arret_charge::date + 1 <@ periode_charges THEN 
					raise notice 'Une nouvelle facture est disponible, sur la période de charge suivante : %', periode_charges;
					CASE 
						WHEN algo_type = 'pertinence' THEN 
							IF date_arret_charge::date + 1 < date_fin_bail OR date_fin_bail IS NULL THEN 
								raise notice 'Bail en cours, ou date_arret_charge < date_fin_bail';
								RETURN TRUE;
							ELSE
								raise notice 'Bail Terminé ( Type de charge couvert sur la période du bail )';
								CONTINUE; -- erreur ? CONTINUE  ?
							END IF;
						WHEN algo_type = 'calcul' THEN
							IF DATE_FIN_BAIL IS NOT NULL AND date_arret_charge = date_fin_bail THEN
								raise notice 'Bail Terminé ( Type de charge couvert sur la période du bail ) ... RAF'; 
								CONTINUE;
							END IF;
						
							date_debut_iteration = date_arret_charge + 1;
						
							IF date_fin_bail IS NOT NULL THEN 
								date_fin_iteration = date_fin_bail;
							ELSE 
								date_fin_iteration = upper( periode_charges );
							END IF;
						else
									null;
					END CASE;
				ELSE
					raise notice 'Pas de nouvelles facture disponible';
					CONTINUE;
					/*
					CASE 
						WHEN algo_type = 'pertinence' THEN NULL; -- ON doit laisser l'algo avancer
						WHEN algo_type = 'calcul' THEN 
							raise notice 'RAF - Continue LOOP !';
							CONTINUE;	
					END CASE;
					*/
				END IF;			
			END IF;			
		
		ELSE 
			raise notice 'Aucune Regularisation Trouvée';
			date_debut_iteration = date_debut_bail;
		END IF; 
	
	   
	    IF algo_type = 'calcul' THEN
	    	d_current = date_debut_iteration;

	    	<<periode>>
	 		LOOP -- temporelle : sur la période ( date debut --- date fin )
				nb_jour = nb_jour + 1 ;
		    	nb_loc = ( select nb_locataires_present( d_current ) );	
		        montant_j  = ( select montant_journalier from charges where d_current::date <@ periode::daterange and fk_type_charge = c );


				-- Specifique Charges Individuelles Exceptionnelles
				if c = 9999 then
					total_reel = ( select sum( montant ) from charges c where fk_type_charge = 9999 and daterange( date_debut_iteration, date_fin_iteration ) @> c.date_emission::date );	

					if total_reel is not null then 
						insert into ligne_regularisation( fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel ) 
			        	values  ( id_new_regularisation, c, ligne_regularisation_type, total_reel, total_reel );
					end if;

					exit periode;
				end if; 
				-- Specifique Charges Collectives Exceptionnelles
				/* TODO : IF 0000 */

		
				-- Spécifique TEOM
				/* TODO : IF 8888 */


				-- pas de facture sur la période, on base le calcul sur un montant arbitraire / forfaitaire / moyenné
				-- TODO : uniquement si le bail est terminé et que lea regul n'est pas cloturable ( toutes les charges ne sont pas encore facturées )
				if montant_j is null and date_fin_bail is not null then 

					raise notice '---- Pas de facture disponible';
					-- dans le cas de l'eau, montant forfaitaire individuel et journalier.
					case when c = 1 then
						raise notice '---- EAU : on se base sur un montant forfaitaire journalier & individuel';
						montant_j  = ( select montant_forfaitaire_journalier_individuel from type_charge where id = c );

						ligne_regularisation_type = 2;
						total_reel = total_reel + montant_j;
          				montant_ind_total = montant_ind_total + montant_j;
						-- calculer le montant journalier moyen sur la periode du bail
	
						

					-- ( cas initial ) on utilise le montant journalier basé sur une facturation réelle
					else
					  raise notice '---- ELEC / GAZ : on se base sur le plus haut montant journalier connu sur la période du bail. CE qui donne un certain reflet de la saisonnalité et optimise ( peu ) la valorisation.';

					  montant_j = ( select max( montant_journalier ) from charges where fk_type_charge = c and periode && ( select periode_occupation from location where id = location_id ) );

					  total_reel = total_reel + montant_j;
			          montant_ind_j = montant_j / nb_loc; -- on divise le montant de la charge par le nb de locataires du jour
			          montant_ind_total = montant_ind_total + montant_ind_j;
		     	  end case;

				else
					-- pour le cas ou le montant journalier de base est défini
					  total_reel = total_reel + montant_j;
			          montant_ind_j = montant_j / nb_loc; -- on divise le montant de la charge par le nb de locataires du jour
			          montant_ind_total = montant_ind_total + montant_ind_j;
				end if;


				--select * from charges where '2024-05-02'::date <@ periode; and fk_type_charge = 1;
		        raise notice 'NB LOCATAIRE : %, montant jour : %, type_charge : %, DATE MAX : %', nb_loc, montant_j, c, date_max;

	     	  	IF d_current = date_fin_iteration THEN
	     	  		raise notice 'd_current = date_fin_iteration';
	     	  		date_fin_iteration = d_current;
					date_max = d_current;
	     	  	END IF;
		         
		     	  raise notice 'MJ ........ %', montant_j;
		     	  raise notice 'Montant Ind J ........ %', montant_ind_j;
		      	  raise notice 'Montant Ind Total ........ %', montant_ind_total;
		       	  raise notice 'Montant Total Réel ........ %', total_reel;
		     	  raise notice 'TYPE CHARGE : %, DATE courante: %, date debut iter : %, date fin iter : %', c, d_current, date_debut_iteration, date_fin_iteration;
		          raise notice 'DATE MAX : %', date_max;      
		
        		-- si on a une date arret > date debut iteration, on peut ajouter la ligne regul
				if date_max is not null and date_max >= date_debut_iteration AND total_reel > 0.00::numeric then
			       		
	       			raise notice 'LIGNE REGUL INSERT';
		       		       		
			        insert into ligne_regularisation( fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel, ts_date_arret ) 
			        values  ( id_new_regularisation, c, ligne_regularisation_type, total_reel, montant_ind_total, date_max );
	
				end if;
		       
				EXIT periode when d_current = date_fin_iteration;

		        d_current = d_current + 1;
		
				raise notice '/////////////////////////////////////////////////////////////';
				raise notice '                   LOOP : Temporel                        ';
				raise notice '/////////////////////////////////////////////////////////////';
      		END LOOP; -- sur période
 		
      		raise notice 'Type charge : %, Date debut bail : %, Date fin bail : %, Debut Iteration : %, Fin Iteration : %, date courante dans la boucle : %', c, date_debut_bail, date_fin_bail, date_debut_iteration, date_fin_iteration, d_current;   
      
			ligne_regularisation_type = 1; -- on réinitialise à la valeur par défault
      		total_reel = 0;
		    montant_ind_total = 0;
		    date_max = null;
			nb_jour = 0 ;
   
			raise notice '/////////////////////////////////////////////////////////////';
			raise notice '                   LOOP : Type Charge                        ';
			raise notice '/////////////////////////////////////////////////////////////';
 		END IF; 
	END LOOP; 

	IF algo_type = 'pertinence' THEN
 		-- aucune pertinence trouvée dans la boucle précédente, dédiées aux charges
 		RETURN false;
 	END IF; 

	IF algo_type = 'calcul' THEN
		-- TODO : recherche des charges INDIVIDUELLES
	end if;	

  	select sum( montant_total), sum( montant_individuel ) into total_global, total_global_ind from ligne_regularisation where fk_regularisation = id_new_regularisation;
  
	--montant_regul = total_global - total_global_ind;
	update regularisation set 
	 	total_charges_reelles_individuelles = total_global_ind,
		total_charges_reelles_globalles = total_global
  	where id = id_new_regularisation;

 	raise notice 'TOTAL GLOBAL: %', total_global; 
	raise notice 'TOTAL GLOBAL INDIVIDUALISE : %', total_global_ind; 
	raise notice 'PROVISION REGLEE : %', provisions_payees;
  	
    RETURN TRUE;
	END
$$
LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER;


-- LIP / Validation de schéma JSON ( une extension dédiée existe )
DROP FUNCTION IF EXISTS regularisation_date_ideale_cloture( int );
CREATE OR REPLACE FUNCTION regularisation_date_ideale_cloture ( id_location int )
RETURNS date as $$
 declare
	bien_id int;
	charge int;
	fact_range daterange;
	bail_periode daterange;
	date_fin_bail date;
	d date;
	date_prochaine_disponibilite date;
	d_emission date;
	dates_disponibilites date[];
	date_butoir date;
	date_theorique_cloture_naturelle date; -- date ultime d'emission / saisie d'une facture de charge récupérable 
	delai_saisi_facture int;
	caution_delai_rbst_legal text; 
	marge_rbst interval = '1 month'; 
	fk_periodicite_facture int;
	periodicite_facture int;
	delta_bail_prochaine_facture_max int = 0;
	regularisation_mode_cloture text; -- 'sur_provision' ( optimiser / accelerer le traitement ) // 'sur_facture' ( 3 ans de délai à réception de toutes les factures, avec obligation de justifier au locataire l'appel de regul ) )
	t int; -- tmp data 
BEGIN
	date_fin_bail = date_fin_bail( id_location );
	if date_fin_bail is null then
		raise exception '[ KO ] - Bail en cours. Cloture de Regularisation impossible.';
	end if;


	bien_id = ( SELECT b.id FROM bien b INNER JOIN actif a ON b.id = a.fk_bien
					INNER JOIN LOCATION l ON l.fk_actif = a.id
					WHERE l.id = id_location );
	if not charges_verifier_factures_sont_saisies( bien_id ) then
		raise exception '[ KO ] - Saisie factures en retard.';
	end if;
	-- FIN DES CAS DE SORTIE INITIAUX


	select
		config -> 'charges_recuperables' ->> 'delais_saisie_factures',
		config -> 'charges_recuperables' ->> 'regularisation_mode_cloture'
	into 
		delai_saisi_facture,
		regularisation_mode_cloture
	from bien b
	where id = bien_id;

	bail_periode = ( select periode_occupation from location where id = id_location );

/*
		On considère qu'une date idéale n'a d'interet que sur des regul de cloture ... La presence ou l'absence d'une regul est donc un critère de choix sans importance.
		On pourrait chercher une date ideale avec un bail en cours. SAns etre impossible, ce travail sur les dates aurait lieu dans le cadre d'un context perpetuellement glissant.
		De plus, on considère pertinente une régul des lors qu'au moins une nouvelle facture est dispo ... 
		 -- ABSENCE DE REGUL :
		if not regul_existe then
		else
			raise notice 'TODO : ++++ REGUL <> NULL.';
			NULL;
		end if;
*/

	for charge in ( select jsonb_object_keys( ( config  -> 'charges_recuperables' -> 'charges' ) ) from bien where id = bien_id )
	loop
		select 
			daterange( min( lower( periode ) ), max( upper( periode ) ) ),
			 max( date_emission )
		into fact_range, d_emission
		from charges where fk_bien = bien_id and fk_type_charge = charge;

		fk_periodicite_facture = ( select config -> 'charges_recuperables' #>> string_to_array( 'charges,' || charge || ',config,periodicite', ',' ) from bien where id = bien_id  );
		periodicite_facture = ( select delai_j from periodicite where id_periodicite = fk_periodicite_facture::int );

		raise notice 'BAIL : %. FACT RANGE : %. TYPE CHARGE : %.', bail_periode, fact_range, charge;
	/*
	*/
		if fact_range @> bail_periode then -- 
			raise notice '---- BAIL inclus dans la periode de facture pour les charges : %.', charge;
			raise notice '---- RAF pour ce type de charge. Attente facture inutile. Cloture naturelle OK ( pas de synthetisation ): %.', charge;
			dates_disponibilites = dates_disponibilites || ( upper( fact_range ) + delai_saisi_facture ); 
		else
			raise notice 'CAS NORMAL / recherche de date + choix de synthetisation..';
			raise notice '---- BAIL non-inclus dans la periode de facture pour les charges ( report ) : %.', charge;
			date_prochaine_disponibilite = ( select d_emission + periodicite_facture + delai_saisi_facture );
			
			-- on garde le delta max pour arriver à une cloture naturelle
			t = date_prochaine_disponibilite - ( select upper( bail_periode ) );
			if t > delta_bail_prochaine_facture_max then
				delta_bail_prochaine_facture_max = t; 
			end if; 

			raise notice 'date_prochaine_disponibilite : %. delta_bail_prochaine_facture : %.', date_prochaine_disponibilite, delta_bail_prochaine_facture_max;	 

			dates_disponibilites = dates_disponibilites || date_prochaine_disponibilite;
		end if;
	end loop;
	
	caution_delai_rbst_legal = ( select config ->> 'caution_delai_rbst' as del from type_bail where id = 1 );
	date_theorique_cloture_naturelle = ( select max( del ) from unnest( dates_disponibilites ) AS del ); 

	raise notice 'caution_delai_rbst_legal : %.', caution_delai_rbst_legal ;
	raise notice 'delta_bail_prochaine_facture_max : %.', delta_bail_prochaine_facture_max;
	raise notice 'date_theorique_cloture_naturelle : %.', date_theorique_cloture_naturelle;
	raise notice 'dates_disponibilites : %.', dates_disponibilites;	
	raise notice 'regularisation_mode_cloture  : %.', regularisation_mode_cloture ;

	case 
		when regularisation_mode_cloture = 'sur_provision' then 
			raise notice 'REGUL MODE = SUR PROVISION';

			if date_theorique_cloture_naturelle < ( date_fin_bail + caution_delai_rbst_legal::interval + marge_rbst ) then
				raise notice 'REGUL NATURELLE ( possible, mais scenario rare )';	
				return date_theorique_cloture_naturelle;
			end if;

			if ( select date_butoir > all ( dates_disponibilites ) ) then
				-- 100% synthetique ( aucune facture ne sera dispo avant la date_butoir ). Cloturable immédiatement
				-- TODO : voir si la charge est 'synthetisable' ( en fonction du mode de synthese et des données dispo )
				-- on suppose que oui !
				raise notice 'REGUL 100%% SYNTHETIQUE';	
				return current_date;
			end if;

			raise notice 'REGUL A SYNTHETISER';
			raise notice E'\t Recherche de la date la plus proche de la limite ( dfb + delai_legal + marge acceptable )';
				-- on cherche la date d'emission de la derniere facture qui rentre dans le range ( delai_rbst_legal + marge_rbst )
				-- on commence par trier le tableau qui contient les dates en fonction des types de charge
				dates_disponibilites = ( select array( select tab from unnest( dates_disponibilites ) as t(tab) order by tab asc ) );
				raise notice E'\t dates_disponibilites SORT ASC: %.', dates_disponibilites;	


				t = 1;
				foreach d in ARRAY dates_disponibilites
				loop 
					raise notice E'\t\t in loop. t: %. d : %. Date butoir : %.', t, d, date_fin_bail + caution_delai_rbst_legal::interval + marge_rbst;	
					raise notice E'\t\t .elem : %. ', dates_disponibilites[ t ];

					if d > ( date_fin_bail + caution_delai_rbst_legal::interval + marge_rbst ) then
						raise notice E'\t\t cas de regul naturelle trouvée ( date de dispo de prochaine fact < date butoir de rbst ).'; 	
						return dates_disponibilites[ t - 1 ]; -- TODO : test toutes les charges à synthetiser 
					end if;
					
					t = t + 1;
				end loop;

		else
			raise notice 'REGUL MODE = HORS PROVISION ( on cherche la date, ou, avec les conditions actuelles, toutes les factures seront théoriquement dispo ( si saisies ).';
			return date_theorique_cloture_naturelle;
	end case;
 
	
 END;
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_dev,public SECURITY DEFINER;
COMMENT ON FUNCTION primmo_bash_dev.regularisation_date_ideale_cloture( int ) IS 'pre conditions : bail  terminé ( ou date fin bail présente ) & ( charges à jour & adjacentes ). 
-- on cherche à profiter de la caution versee pour gérer la dernière regularisartion de charges.
		--> +++ : simmlifification 
			-- permet de solder la caution
			-- restituer au locataire 
			-- intégreer la regul des charges au plus tot
			-- alègement mental, limite le suivi, les relances etc
		--> --- 
			-- limite de conformité 1 ( le rbst de la caution & la regul des charges sont 2 opérations différentes )
			-- limite de conformité 2 ( le délai pour que la regul soit effective, peut dépasser le délai légal ).
			-- une petite marge est acceptable, dans le sens ou un locataire ne se plaindra pas.
			-- Mais, cela peut mettre le locataire en difficulté ( en attente de sa caution ) 
			-- impose une solution de ''synthétisation des charges
	 
	  En prenant la config du bien, on connaît :
	  		les type Charge récupérables à considérer
	  		les périodicités des types de charges récupérables

	  IDEE :
	  		pour toute charge recupérable : si date fin bail n''est pas incluse dans la dernière période facturée
	  		alors :
	  			on cherche la prochaine échéance ( max( upper( periode ) ) ) 
	  			on confirme que la dfb est bien incluse dans la période ( ce qui doit etre le cas à 100% )
	  			on stocke la date_prochaine_echeance dans [ date_optimmisee ]
	  
	  		en sortie de boucle, [ date_disponibilite ] contient ttes les échéances qand à la disponibilité des factures à venir
	  		en extraire date_disponibilite_madate_theorique_cloture_naturelleue_cloture_naturelle entre la dfb et la date_disponibilite_max
	  
	  		-> On raporte ça au délai légal
	  			- CLEF DU SPECTACLE -
	 	 			avec la date optimée :
	 					on saura exactement :	
	 						chiffrer naturellement les charges facturables au réel ( facture disponible et incluant la dfb ).
	 						synthétiser les charges dont le délai de disponibilité des factures est trop long ( hos délai légal )
	 					lors de la cloture des charges, elle donne le choix de :
	 						pour temporiser la regul de cloture à la date optimisée ( minimise la synthétisation / maximise la naturalisation )
	 						choix UI ? Algo decisionnel ?
	 						de valider la clôture à la date demandée ( le miw naturel / synthetique dépends des conditions )
	 				
	  
	  		-> Confusion entre le rbst de la caution et la gestion des charges récupérables / provisions ( clause dans le bail ) 
			on s''ajoute une marge ( paramétrée dans le code à 30j )
	  
';
SELECT regularisation_date_ideale_cloture( 23 );


/*
DROP FUNCTION IF EXISTS regularisation_date_ideale_cloture;
CREATE OR REPLACE FUNCTION regularisation_date_ideale_cloture ( location_id int )
RETURNS void as $$
 DECLARE 
	dfb date;
	date_debut_recherche date;
	date_prochaine_disponibilite date;
	date_disponibilite_max date;
	date_disponibilite date[];
	date_theorique_cloture_naturelle int;
 BEGIN
	 * 		bail  terminé ( ou date fin bail présente )
	dfb = ( SELECT date_fin_bail( location_id ) );
	if dfb is null then
		raise exception '[ KO ] - La date fin de bail n''est pas nulle.' using hint = 'La date fin de bail doit etre définie pour permettre une recherche de date idéale pour la régularisaztion.'; 
	end if;
	 * 		charges à jour & adjacentes


	/*
	 * ALGO
	 * pre conditions : 
	 * 
	 * 
	 * variable :
	 * 
	 * 
	 * En prenant la config du bien, on connaît :
	 * 		les type Charge récupérables à considérer
	 * 		les périodicités des types de charges récupérables
	 *  
	 * 
	 * LEVIER PRINCIPAL : ( présence ou pas de régul )
	 * SANS REGUL :
	 *		par type charge => date debut recherche = date debut bail
	 * AVEC REGUL(S) :
	 *		par type charge => date debut recherche = dernière date d'arrêt
	 * 
	 * 
	 * IDEE :
	 * 		pour toute charge recupérable : si date fin bail n'est pas incluse dans la dernière période facturée
	 * 		alors :
	 * 			on cherche la prochaine échéance ( max( upper( periode ) ) ) 
	 * 			on confirme que la dfb est bien incluse dans la période ( ce qui doit etre le cas à 100% )
	 * 			on stocke la date_prochaine_echeance dans [ date_optimmisee ]
	 * 
	 * 		en sortie de boucle, [ date_disponibilite ] contient ttes les échéances qand à la disponibilité des factures à venir
	 * 		en extraire date_disponibilite_max permet d'obtenir ldate_theorique_cloture_naturelle entre la dfb et la date_disponibilite_max
	 * 
	 * 		-> On raporte ça au délai légal
	 * 			- CLEF DU SPECTACLE -
	 *	 			avec la date optimée :
	 *					on saura exactement :	
	 *						chiffrer naturellement les charges facturables au réel ( facture disponible et incluant la dfb ).
	 *						synthétiser les charges dont le délai de disponibilité des factures est trop long ( hos délai légal )
	 *					lors de la cloture des charges, elle donne le choix de :
	 *						pour temporiser la regul de cloture à la date optimisée ( minimise la synthétisation / maximise la naturalisation )
	 *						choix UI ? Algo decisionnel ?
	 *						de valider la clôture à la date demandée ( le miw naturel / synthetique dépends des conditions )
	 *				
	 * 
	 * 		-> Confusion entre le rbst de la caution et la gestion des charges récupérables / provisions ( clause dans le bail )
	 * 
	 * 
	 * 		 
	 */ 
	EXCEPTION
		when others then 
			RAISE ExCEPTION 'Kinda EXception Test' USING HINT = 'Provide a value of at least 10';
 END;
$$ LANGUAGE plpgsql SET search_path TO primmo_bash_dev,public SECURITY DEFINER;
*/
