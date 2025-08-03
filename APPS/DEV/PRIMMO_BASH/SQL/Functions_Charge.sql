/* FONCTIONS CHARGES */
/*
 * TODO :
 * 	
 *
 * LISTE :
 * -- FONCTIONNEL :
 * 		charges_lister
 * 		charge_est_facturee_sur_annee
 * 		charges_sont_facturees_sur_annee
 * 		verifier_factures_sont_adjacentes
 *		 charges_verifier_factures_sont_saisies
 * 		verifier_factures_sont_completes
 * 		charges_sont_cloturables
 * 		charges_sont_cloturees
 * 		charges_sont_periodes_fusionnables
 * 
 * 	-- REPORTING :
 * 		charge_reporting_est_periode_sur_meme_annee
 * 		charge_reporting_get_montant_specifique_charge
 * 		charge_reporting_point_de_situation
 * 
 * 		
 */
DROP FUNCTION IF EXISTS primmo_bash_dev.charges_lister( integer );
CREATE OR REPLACE FUNCTION primmo_bash_dev.charges_lister(id_bien integer)
RETURNS TABLE(label_bien text, label_type_charge text, ref text, date_emission date, periode daterange, montant numeric, note text) 
AS $$
	SELECT
		b.label,
		tc.label,
		c.reference_facture,
		c.date_emission::date,
		c.periode,
		c.montant,
		c.note
	FROM
		charges c
	INNER JOIN type_charge tc ON
		tc.id = c.fk_type_charge
	INNER JOIN BIEN B ON
	B.id = c.fk_bien
	WHERE
	fk_bien = id_bien
	ORDER BY
	tc.label,
	c.periode DESC;
$$
LANGUAGE SQL PARALLEL SAFE SECURITY DEFINER SET search_path TO 'primmo_bash_dev' STRICT;


DROP FUNCTION IF EXISTS primmo_bash_dev.charge_est_facturee_sur_annee ( integer, numeric );
CREATE OR REPLACE FUNCTION primmo_bash_dev.charge_est_facturee_sur_annee (  arg_type_charge integer, annee numeric )
RETURNS boolean AS
$$
 declare
   start_work_year date;
   end_work_year date;
   work_year_range daterange; 
   type_charge_existe boolean;
   est_couverture_ok boolean;
 begin
	raise notice 'FONCTION : charge_est_facturee_sur_annee : arg 1 : type_charge : %, arg 2 : % ', arg_type_charge, annee;

	type_charge_existe = ( select id::boolean from type_charge where id = arg_type_charge ); 
	raise notice '%', type_charge_existe;

	if type_charge_existe is null then
		raise exception 'Le type de charge demandé est inexistant.';  
	end if;

	start_work_year = date( annee || '-01-01' );
	end_work_year = date( annee || '-12-31' );

	work_year_range = daterange( start_work_year, end_work_year, '[]' );

	est_couverture_ok = ( select coalesce( range_agg( periode ) @> work_year_range, false )
	from primmo_bash_dev.charges 
	where 
		fk_type_charge = arg_type_charge
		and ( 
			annee = extract ( year from lower( periode ) )::numeric 
			OR 
			annee = extract ( year from upper( periode ) )::numeric 
			)
	);  
	return est_couverture_ok;
 end
$$
LANGUAGE plpgsql PARALLEL SAFE SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- SELECT primmo_bash_dev.charge_est_facturee_sur_annee ( 3, 2024 );


DROP FUNCTION IF EXISTS primmo_bash_dev.charges_sont_facturees_sur_annee( integer );
CREATE OR REPLACE FUNCTION primmo_bash_dev.charges_sont_facturees_sur_annee(  arg_type_charge integer = 999999 )
RETURNS table( annee int, type_charge int, label TEXT, est_completude_annuelle boolean, periode_annuelle daterange ) AS
$$
 declare
   work_year integer;
   start_work_year date;
   end_work_year date;
   work_year_range daterange; 
   actual_year integer;
   tc int;
   label text;
   est_couverture_ok boolean;
   type_charge_requis int [] := ARRAY[1,2,3];
 begin
    raise notice 'FONCTION : charges_sont_facturees_sur_annee: arg 1 : type_charge : % ( 999999 is default )', arg_type_charge;

	SELECT EXTRACT( YEAR FROM current_date ) into actual_year;
    select min ( extract ( year from ( lower( periode ) ) ) ) into work_year from primmo_bash_dev.charges;
	
	-- renvoyer un resultat du type ( ' annee ', ' type charge ', ' est_complet ' )
	<<year_loop>>
	LOOP
		-- en l'absence de type_charge fourni on boucle sur tous les types charges requis ...
		if arg_type_charge = 999999 then 
			raise notice 'Type Charge par défaut, boucle sur tous les types charges requis.%', type_charge_requis;
			<<type_charge_loop>>
			foreach tc in array type_charge_requis loop
				raise notice 'Année en cours : %', work_year;
				raise notice 'Type Charge en cours : %', tc;
	
				-- 1 - selection des eligible sur la periode
				-- 2 - vérification de l''adjacence des factures, on cherche à ce qu'il ne manque pas de factures sur la période
				-- 3 - recherche de la couverture annuelle
				start_work_year = date( work_year || '-01-01' );
				end_work_year = date( work_year || '-12-31' );
				work_year_range = daterange( start_work_year, end_work_year, '[)' );  
 
				with couverture_factures_annuelle as (
					select * from primmo_bash_dev.charges where fk_type_charge = 2 and 2024 = extract ( year from ( lower( periode ) ) )
						UNION
					select * from primmo_bash_dev.charges where fk_type_charge = 2 and 2024 = extract ( year from ( upper( periode ) ) )
					order by id
				) select range_agg( periode ) @> work_year_range into est_couverture_ok from couverture_factures_annuelle;
	
				raise notice 'EST COUVERTURE OK : %', est_couverture_ok ;
				annee = work_year;
				type_charge = tc;
				label = 'TMP LABEL';
				est_completude_annuelle = est_couverture_ok; 
				return next;
			end loop;
		else
			raise notice 'Type Charge fourni, on limite au type charge demandé : %', type_charge;
		end if;

		if work_year = actual_year then
			raise notice 'L''année de travail est égale à l''année en cours'; 
			exit;
		end if;

		work_year := work_year + 1;

	END LOOP;
   return;
 end
$$
LANGUAGE plpgsql PARALLEL SAFE SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;
-- SELECT * FROM primmo_bash_dev.charges_sont_facturees_sur_annee ( 1 );


DROP FUNCTION IF EXISTS primmo_bash_dev.verifier_factures_sont_adjacentes( int, int );
CREATE OR REPLACE FUNCTION primmo_bash_dev.verifier_factures_sont_adjacentes( bien_id int, tc int )
RETURNS boolean AS
$$
 	/*
     RAISE NOTICE 'FUNCTION : verifier_factures_sont_adjacentes pour un bien donné !';
 	 * ALGO
 	 * precondition :
 	 * 		le bien dispose de charges recuperables
 	 * 
 	 * 	pour chaque type de charge recuperables :
 	 * 		on cherche à vérifier, que les factures sont bien adjacentes depuis la date de mise en service
 	 */

	/* LIP SQL.
	*	Nested CTE. The recurse's base case is made from the result of another CTE ( allowing to work the initial dataset ).
	* 	Recusrives part of CTE must be defined 1st. As understood.
	* 		+ only inner join ( outer join ko )
			+ limit clause is not possible 
	* 	UNION -> ordering is placed at the end of the query block ( can't sub ordering )
	*
	*	range_agg ( if card = 1, no gaps, but can overlap )
	*	range_intersect_agg ( search common periode shared by the ranges in arguments )
	*	range_merge ( merge range from min( lower ) to max( upper )

	* Testing -|- is a an interline related pb, hence like hierarchical date, temporal data can be work with recursivity ( with dates as pivot point )
	*/
	WITH RECURSIVE r_cte AS (
		-- première CTE ( non recursive ) pour injecter un jeu de données triées dans la cte recursive 
		with first_id as (
			SELECT 
				fk_type_charge, 
				id, 
				periode AS p 
			FROM charges 
			where fk_type_charge = tc order by id limit 1
		)
		SELECT fk_type_charge, id, p FROM first_id f 
 
		UNION
 
		SELECT 
			c.fk_type_charge, 
			c.id, 
			c.periode as p 
		FROM charges c 
		inner join r_cte r on r.fk_type_charge = c.fk_type_charge  
		where  
			r.id < c.id 
			and
		  	r.p -|- c.periode
	) SELECT 
		case when ( select count(*) FROM r_cte  ) = ( select count(*) from charges where fk_type_charge = tc ) then
			TRUE
		ELSE
			FALSE
		end case;
$$
LANGUAGE sql PARALLEL SAFE SET search_path TO 'primmo_bash_dev' SECURITY DEFINER STRICT;
SELECT verifier_factures_sont_adjacentes( 1, 1 );


-- Pour vérifier la bonne saisie, tenant compte de la périodicité des factures et d'un délai de saisie, des factures pour toutes les charges récupérables d'un bien donné.
-- PARAM : date_j a utiliser uniquement pour les tests
DROP FUNCTION IF EXISTS primmo_bash_dev.charges_verifier_factures_sont_saisies( int );
CREATE OR REPLACE FUNCTION primmo_bash_dev.charges_verifier_factures_sont_saisies( bien_id int, d_jour date default current_date )
RETURNS boolean AS
$$
 DECLARE
	types_charges int[];
	charge int;
	conf jsonb; 
	date_mise_en_service date;
	fact_range datemultirange;
	delai_saisi_facture int;
	delai_derniere_facture int;
	fk_periodicite_facture text;
	periodicite_facture int;
	limite_max int; -- valeur statique ( stocke le delai maximale en j au dela duquel on considère incomplet / à actualiser le stock de facture ). On y ajoute la periodicite facture + une marge
 BEGIN
 	/*
 	* ALGO
 	* precondition :
 	* 		le bien dispose de charges recuperables
 	* 
 	* 	pour chaque type de charge recuperables :
 	* 		on cherche à vérifier, que les factures sont bien adjacentes
 	* 
 	*/
    RAISE NOTICE 'FUNCTION : charges_verifier_factures_sont_saisies ( param #1 : bien_id )!';
	
	if ( select ( select config -> 'charges_recuperables' from bien where id = bien_id ) is null ) then
		raise exception '[ ERROR ] - Aucune charge récupérable pour le bien à traiter : %', bien_id;
	end if;

	select 
		mise_en_service,
		config -> 'charges_recuperables',
		config -> 'charges_recuperables' ->> 'delais_saisie_factures'
	into 
		date_mise_en_service, 
		conf,
		delai_saisi_facture
	from bien b
	where id = bien_id;
	
	for charge in ( select jsonb_object_keys( jsonb_path_query( conf, '$.charges' ) ) )
	loop
		raise notice 'LOOP sur types_charges ... en cours : %. %.', charge, pg_typeof( charge );

		fact_range = ( select range_agg( periode ) from charges where fk_bien = bien_id and fk_type_charge = charge );
		if fact_range is null then
			raise notice '[ KO ] - Aucune facture de charge saisie pour le bien à traiter : %, et le type de charge : %.', bien_id, charge;
			return false;
		end if;
		/*
			* LIP. PG ARRAYs <> forms : ( string_to_array, ARRAY[], ( '{ ... }' )::text[] ). Some only accept litteral, some accept variables. Depending of how the parser works. 
				fk_periodicite_facture = ( select conf #>> ( '{' || 'charges,' || charge || ',config,periodicite' || '}' )::text[] as C from bien where id = 1  );
		*/
		fk_periodicite_facture = ( select conf #>> string_to_array( 'charges,' || charge || ',config,periodicite', ',' ) from bien where id = bien_id  );
		periodicite_facture = ( select delai_j from periodicite where id_periodicite = fk_periodicite_facture::int );

		raise notice 'FACT Range :%. Date mise en service: %. fk_periodicite_facture: %. periodicite_facture : %.', fact_range, date_mise_en_service, fk_periodicite_facture, periodicite_facture;

		if ( select count( * ) from unnest( fact_range ) ) > 1 then
			raise warning 'Les factures ne sont pas contigues ( cas rarissime, car un insert trigger vérifie cela ). : %.', fact_range;
			return false;
		end if;

		-- sortie si la date de mise en service n'est pas dans le span des factures
		if ( not fact_range @> date_mise_en_service ) then
			raise warning 'La date de mise en service n''est pas incluse dans le srange des factures. : ';
			return false;
		end if;

		delai_derniere_facture = d_jour - upper( fact_range );
		limite_max = periodicite_facture + delai_saisi_facture;
		
		if delai_derniere_facture > limite_max then
			raise warning 'delai_derniere_facture : %. limite_max : %.', delai_derniere_facture, limite_max;
			return false;
		end if;
	
	end loop;

	--

	raise warning '[ OK ] - Tous les cas d''échecs précédents identifiés sont purgés !';
	RETURN TRUE;
END
$$
LANGUAGE plpgsql PARALLEL SAFE SET search_path TO 'primmo_bash_dev' SECURITY DEFINER STRICT;
-- SELECT verifier_factures_sont_saisies( 1 );


-- SSI on a une date de fin de bail pour un locataire donné
-- VRAI, si à la date de fin de bail, toutes les factures sont présentes
-- FAUX sinon
-- TODO : lier les charges aux biens / actifs
DROP FUNCTION IF EXISTS primmo_bash_dev.charges_sont_cloturables;
CREATE OR REPLACE FUNCTION primmo_bash_dev.charges_sont_cloturables( id_location integer )
RETURNS boolean AS
$$
 declare
   tab_char TEXT := E'\t';
   cloturable boolean;
   est_cloture boolean;
   date_fin_bail date;
   type_charge_requis int [] := ARRAY[1,2,3];
   nb_type_charge_requis int = cardinality( type_charge_requis ); 
 begin
	 raise notice 'FONCTION : Charges sont cloturables';
  
	 est_cloture = ( SELECT est_charge_cloture FROM location AS c WHERE id = id_location );
	 if est_cloture then 
	 	raise notice '% Charges déjà cloturée pour le locataire id : %', tab_char,  id_location;
		return false;
	 end if;

    date_fin_bail = ( select upper( periode_occupation) from location where id = id_location );
   
  -- la date de fin de bail doit etre incluse dans au moins une période, pour tout type de factures ;
  if date_fin_bail is null then 
		raise notice '% Bail en cours pour le locataire : %', tab_char, id_location; 
		return false;
  else 
		raise notice '% Bail Terminé pour le locataire : %. Fin bail : %', tab_char, id_location, date_fin_bail; 
	if ( select exists( 
	      select 
			count(*) 
		  from charges 
	      where date_fin_bail::date <@ periode::daterange 
	      	and fk_type_charge IN ( select unnest( type_charge_requis ) )
			-- and fk_type_charge = ANY ( type_charge_requis )
	      	having count(*) = nb_type_charge_requis )
   ) then
 		raise notice '% Toutes les factures sont disponibles pour le locataire id : %', tab_char, id_location;
		return true;
    else
		raise notice '% Factures manquantes pour le locataire id : %', tab_char, id_location; 
		return false;
  	end if;
  end if;
    
 end
$$
LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER STABLE STRICT;


DROP FUNCTION IF EXISTS primmo_bash_dev.charges_sont_cloturees( int );
CREATE OR REPLACE FUNCTION primmo_bash_dev.charges_sont_cloturees( IN locataire_id integer )
RETURNS boolean AS
$$
 	select EST_CHARGE_CLOTURE from primmo_bash_dev.LOCATION C where id = locataire_id;
$$
LANGUAGE sql VOLATILE SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS primmo_bash_dev.charges_sont_periodes_fusionnables ;
CREATE OR REPLACE FUNCTION primmo_bash_dev.charges_sont_periodes_fusionnables( type_facture integer )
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
LANGUAGE plpgsql SET search_path TO primmo_bash_dev SECURITY DEFINER STRICT;


DROP FUNCTION IF EXISTS charge_reporting_est_periode_sur_meme_annee( int );
CREATE OR REPLACE FUNCTION charge_reporting_est_periode_sur_meme_annee( id_charge int )
RETURNS boolean
AS $$

	select 	
		EXTRACT( YEAR FROM lower( periode ) ) = EXTRACT( YEAR FROM upper( periode  ) )
	from charges where id = id_charge;

$$ LANGUAGE sql SECURITY DEFINER SET search_path  TO primmo_bash_dev,public STRICT;	


DROP FUNCTION IF EXISTS charge_reporting_get_montant_specifique( int );
CREATE OR REPLACE FUNCTION charge_reporting_get_montant_specifique( id_charge int )
RETURNS numeric( 10, 2 )
AS $$
BEGIN
	raise notice 'FONCTION : charge_reporting_get_montant_specifique';

	return ( 
		select 
			CASE
				WHEN not charge_reporting_est_periode_sur_meme_annee( id ) THEN
					( 
						( upper( periode ) - 
							( to_date( concat( EXTRACT ( YEAR FROM upper( periode ) ), '-01-01' ), 'YYYY-MM-DD' )
								) ) * montant_journalier
					)
				else 
					montant
			end as s
			from charges where id = id_charge );
END
$$ LANGUAGE plpgsql SECURITY DEFINER SET search_path  TO primmo_bash_dev,public STRICT;	


DROP FUNCTION IF EXISTS primmo_bash_dev.charge_reporting_point_de_situation;
CREATE OR REPLACE FUNCTION primmo_bash_dev.charge_reporting_point_de_situation( id_bien integer )
RETURNS table( "Année" text, "Montant" text, "Label" text ) AS
$$
begin
	-- TODO : WIP TUI : inserer des séparateurs de groupe ( > améliorer la lisibilité du résultat / archaîc dataviz ! )
		-- hack window function ( lag 
	if exists( select id from bien_lister_avec_charges_collectives_regularisables( ) where id = id_bien ) then
		return query SELECT
			CASE WHEN EXTRACT( YEAR FROM date_emission )::text IS NULL THEN
				'GRAND TOTAL :'
				ELSE
					EXTRACT( YEAR FROM date_emission )::text 
			END "Année",		
			-- micro fonction externe, pour 'dupper' le moteur SQL et sortir la colonne id de la clause group by ( qui annulerait tout l'interet de l'operation.
			-- La précision impose de gérer les périodes de facture à cheval sur 2 année en ne tenant compte que de la periode sur l'année en cours ...
			concat( sum( charge_reporting_get_montant_specifique( c.id )::numeric( 10, 2 ) ), ' €' ) AS somme,
			CASE 
					WHEN EXTRACT( YEAR FROM date_emission )::text IS NULL AND tc.LABEL IS NULL THEN 
						'-'
					WHEN tc.LABEL IS NULL THEN
						'TOTAL ANNUEL'
					ELSE
						tc.LABEL
			END "Label"
		FROM charges c
		INNER JOIN type_charge tc ON tc.id = c.fk_type_charge
		WHERE  
			fk_type_charge IN ( select jsonb_object_keys( config  -> 'charges_recuperables' -> 'charges' )::smallint from bien where id = id_bien )
		GROUP BY ROLLUP ( EXTRACT( YEAR FROM date_emission ), tc.LABEL )
		ORDER BY "Année", tc.LABEL;
	end if;

end 
$$ LANGUAGE plpgSQL STABLE SET search_path TO primmo_bash_dev SECURITY DEFINER;
SELECT * FROM charge_reporting_point_de_situation( 1 )  


/*
DROP FUNCTION IF EXISTS appel_de_charge( int, TEXT, int, boolean );
CREATE OR REPLACE FUNCTION appel_de_charge( IN locataire_id integer , IN type_regul text, IN montant integer DEFAULT 0, est_reelle boolean DEFAULT true )
RETURNS regularisation_out_type AS
$$
 declare
  regularisation_existe boolean;
  date_derniere_regularisation date;
  regularisation_est_cloturable boolean := true;
  date_debut_bail date;
  date_fin_bail date;
  date_regul date = now();
  montant_regul numeric := 0;
  cas_calcul_provision integer;
  provisions_payees numeric;
  est_cloture boolean;
  oResult regularisation_out_type;
 begin
	   raise notice 'FONCTION appel_de_charge. Type : %', type_regul;
	 -- EXCLUSIONS ...
	est_cloture = ( select EST_CHARGE_CLOTURE from TEST.COLOCATAIRE C where id = locataire_id );

	if est_cloture then
		raise exception 'END - LOCATAIRE : % : CHARGES DEJA CLOTUREES. ', locataire_id;
	end if;

	if not est_forcee and not regularisation_est_pertinente( locataire_id ) then
		oResult.msg =  'Pas de nouvelles charges à impacter au locataire : ' || locataire_id;
		oResult.value = null; 
		return oResult;
	end if;
   
  	regularisation_est_cloturable = charges_sont_cloturables( locataire_id );

 	raise notice 'Regularisation Est Cloturables : %', regularisation_est_cloturable;
 
  if regularisation_est_cloturable THEN 
	UPDATE location set est_charge_cloturable = regularisation_est_cloturable where id = locataire_id;
  end if;
 
  regularisation_existe := regularisation_est_presente( locataire_id );
    
  date_debut_bail = ( select lower ( periode_occupation ) from location where id = locataire_id );
  date_fin_bail = ( select upper ( periode_occupation ) from location where id = locataire_id ); 
  date_derniere_regularisation  = ( select max( ts_date_regularisation ) from regularisation where fk_location = locataire_id ); 
  
  provisions_payees = calcul_provisions_payees( locataire_id, date_regul );
  raise notice 'Provisions Payées : %', provisions_payees; 


   -- possible à tout moment du bail ( fin / cours de bail )
  if est_forcee then
	-- est_forcee_forfaitaire // dans ce cas pas de ligne_regularisation. On demande un forfait au locataire
		INSERT INTO regularisation ( fk_location, ts_date_regularisation, total_charges_provisionnees, est_forcee_forfaitaire, note ) 
		VALUES 
		( locataire_id, date_regul, provisions_payees, true, '' );
    -- crée la régul sans autre calcul.
    -- TODO : 2 types arbitraire et basée sur moyenne

    -- pas cloturable
    if date_fin_bail is not null then
    	raise notice 'CLOTURABLE- Forçage régularisation pour bail en cours : %', date_fin_bail;
		
      -- WORK Here ! -- montant not null ! -- insert into regularisation () values ();
    else
      	raise notice 'NON CLOTURABLE - Forçage régularisation pour bail en cours : %', date_fin_bail;
     	
    end if; 
   
   IF est_reelle THEN 
		INSERT INTO regularisation ( fk_location, ts_date_regularisation, total_charges_provisionnees, total_charges_reelles_individuelles, est_forcee, note ) 
		VALUES 
		( locataire_id, date_regul, provisions_payees, montant, true, '' );
	END IF;
	-- else insert into view ... estimates will always run run real data ( computed regularisation ) 

	oResult.msg = 'Nouvelle régularisation créee';
	oResult.msg = montant;
	return oResult;
  end if;
 
 
	-- pas de sortie anticipée, cas d'anulation fonctionnelle purgés ... on peut créer la régul
	-- crea REGUL
	-- on crée la régularisation temporaire / manque : total_charges_reelles / total_global_ind

	-- core_charge = fonction en tronc commun avec est_pertinente
  	-- PERFORM core_charges( locataire_id, 'calcul', TRUE, provision_paye  );

 	-- TODO : recherche de type de charges exceptionnelles
 
  if regularisation_est_cloturable then
	UPDATE location set est_charge_cloture = true where id = locataire_id;
  end IF;
 
 	-- SELECT value INTO id_regul FROM kv_table WHERE  
  montant_regul = ( select credit_bailleur_sur_provision from regularisation where FK_COLOCATAIRE = locataire_id ORDER BY id DESC LIMIT 1 ); 

  raise notice 'A REGLER : %', montant_regul;
  
  oResult.msg = 'Nouvelle régularisation créee';
  oResult.value = montant_regul;
  return oResult;
end
$$
LANGUAGE plpgsql VOLATILE SET search_path TO 'primmo_bash_dev' SECURITY DEFINER STRICT;
*/
