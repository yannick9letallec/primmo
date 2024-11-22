set search_path to 'test';

CREATE OR REPLACE FUNCTION f_trg_charges_insert()
RETURNS TRIGGER as $$
 DECLARE
   r colocataire%rowtype;
 BEGIN
  raise notice 'FUNCTION : f_trg_charges_insert WKS !';
 
  -- on vérifie que les dates sont bien adjacentes
 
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


CREATE OR REPLACE FUNCTION verifier_charges_sont_adjacentes()
RETURNS boolean AS
$$
 declare
   
 begin
     raise notice 'FUNCTION : verifier_charges_sont_adjacentes WKS !';
   return true;
 end
$$
LANGUAGE plpgsql
PARALLEL SAFE
SET search_path TO 'test'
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
   fin_bail date;
 begin
  
  select upper( periode_occupation) into fin_bail from colocataire where id = id_locataire;
   
   raise notice '%', fin_bail; 
   
  -- la date de fin de bail doit etre incluse dans au moins une période, pour tout type de factures ;
  if fin_bail is not null and ( 
    select exists( 
      select count(*) from charges 
      where fin_bail::date <@ periode::daterange 
        and fk_type_charge IN ( 1, 2, 3 )
      having count(*) = 3 )) 
    then return true;
    else return false;
  end if;
    
 end
$$
STABLE
LANGUAGE plpgsql
SET search_path TO 'test'
SECURITY DEFINER;

select charges_sont_cloturables( 1000001 );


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


CREATE OR REPLACE FUNCTION charges_sont_pertinentes( id_locataire integer, date_regul text default now() )
RETURNS boolean AS
$$
 declare
   	est_pertinent boolean = false;
   	date_regul_old date;
	date_debut_bail date;
	periode_locataire daterange; 
	periode_charges daterange;
 begin

	 if charges_sont_cloturables( id_locataire) then 
	 	return true;
	 end if;
	
	select max( max( date_regul ) ) into date_regul_old from TEST.REGULARISATION R where FK_COLOCATAIRE = id_locataire;
	
	if date_regul_old is not null then 
		raise notice 'Regularisation trouvée pour le locataire : %, date derniere regul : %', id_locataire, date_regul_old; 
		-- on cherche des dates de factures supérieures à la date d'arrêt des lignes_de_regul de la dernière regul trouvée
		periode_locataire  = daterange( date_regul_old, date_regul );
	else 
		-- pas de régul. On cherche des dates de facture supérieures à la date de début de bail du locataire
		select lower( PERIODE_OCCUPATION  ) into date_debut_bail from TEST.COLOCATAIRE C where id = id_locataire ;
	
		raise notice 'Regularisation non trouvée pour le locataire : %, date derniere regul : %', id_locataire, date_regul_old;
		raise notice 'Utilisation du début de bail pour la recherche de pertinence : %', date_debut_bail;
	
		periode_locataire  = daterange( date_debut_bail, date_regul );		
	end if;
	
	select daterange( min( lower( periode ) ), max( upper( periode ) ) ) into periode_charges from charges where EST_FRACTIONNABLE and PERIODE && periode_locataire;
	
	select periode_locataire  && ( union des 3 types de charges ) into est_pertinent;
		 
	return pertinent;
 end
$$
STABLE
LANGUAGE plpgsql
SET search_path TO 'test'
SECURITY DEFINER;

select charges_sont_pertinentes( 3 );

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
        when cas = 4 then
          if ( select upper( periode_occupation ) from colocataire where id = locataire_id ) is null then
            raise exception 'CAS 4 : date_fin_bail KO.';
          end if;
          
          d_regul_old = lire_derniere_date_regul( locataire_id );
          
          select provision_charge_mensuelle * ( extract( years from age ( upper( periode_occupation ), d_regul_old::date ) ) * 12 )
            +
            ( provision_charge_mensuelle * extract( month from age ( upper( periode_occupation ), d_regul_old::date ) ) )
            +
            ( ( provision_charge_mensuelle / 30.5 ) * extract( day from age( upper( periode_occupation ), d_regul_old::date ) ) ) 
          into m
          from colocataire  where id = locataire_id;
        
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


CREATE OR REPLACE FUNCTION appel_de_charge( IN locataire_id integer default null, IN est_forcee boolean DEFAULT false, IN montant integer DEFAULT 0 )
RETURNS money AS
$$
 declare
  v integer; -- used by the foreach loop
  nb_loc int;
  id_regularisation int;
  regularisation_existe boolean;
  date_derniere_regularisation date;
  regularisation_est_finale boolean := false;
  regularisation_est_cloturable boolean := true;
  date_debut_iteration date;
  date_fin_iteration date;
  date_debut_bail date;
  date_fin_bail date;
  d_current date;
  date_debut_periode_globale date;
  date_fin_periode_globale date;
  date_max date;
  date_regul date;
  date_max_regul date;
  total_reel money := 0;
  total_ind money := 0;
  total_global money := 0;
  total_global_ind money := 0;
  montant_ind_j money := 0;
  montant_ind_total money := 0;
  montant_j money;
  montant_regul money := 0;
  cas_calcul_provision integer;
  provision_paye money;
  types_charges_provisionnees integer[] = ARRAY[ 1, 2, 3 ];
  est_finale boolean;
  est_cloture boolean;
 begin
 -- DEPART
  date_regul = now();
   
  	regularisation_est_cloturable = charges_sont_cloturables( locataire_id );
 	raise notice 'Regularisation Est Cloturables : %', regularisation_est_cloturable;
 
	select EST_CHARGE_CLOTURE into est_cloture from TEST.COLOCATAIRE C where id = locataire_id;
	
	if est_cloture then
		raise exception 'Les charges sont déjà cloturées pour ce locataire : %', locataire_id;
	end if;
 

  if regularisation_est_cloturable then
	UPDATE colocataire set est_charge_cloturable = regularisation_est_cloturable where id = locataire_id;
  end if;
 
  regularisation_existe := verifier_regularisation_existe( locataire_id );
    
  select lower ( periode_occupation ) INTO date_debut_bail from colocataire where id = locataire_id;
  select upper ( periode_occupation ) INTO date_fin_bail from colocataire where id = locataire_id;  
  select max( ts_date_regularisation ) into date_derniere_regularisation from regularisation where fk_colocataire = locataire_id; 
  --select count(*) INTO regularisation_existe from regularisation where fk_colocataire = locataire_id;
  
  if not regularisation_existe then
    date_debut_iteration := date_debut_bail;

   if regularisation_est_cloturable then
    	raise notice 'Regularisation Non Trouvee & Charges Cloturables';
	    date_fin_iteration := date_fin_bail;
	    cas_calcul_provision = 1; 
  	else
    	raise notice 'Regularisation Non Trouvee & Charges Non Cloturables';
	    date_fin_iteration = null;
	    cas_calcul_provision = 2;    
	end if;
	
  else -- regularisation existe
   	date_debut_iteration := date_derniere_regularisation;
   
  	if regularisation_est_cloturable then
    	raise notice 'Regularisation Trouvee & Charges Cloturables';
	    date_fin_iteration := date_fin_bail;
	    cas_calcul_provision = 4;
  	else
  		raise notice 'Regularisation Trouvee & Charges Non Cloturables'; 
	    date_fin_iteration = null;
	    cas_calcul_provision = 3;
	end if;
  end if;
  
  provision_paye = calcul_provisions_payees( locataire_id, cas_calcul_provision, date_regul::text );
  raise notice 'Cas : %. Provisions Payées : %', cas_calcul_provision, provision_paye; 

 
   -- possible si fin de bail
  if est_forcee then
    -- crée la régul sans autre calcul.
    -- montant
   -- date_fin_bail := date_fin_bail ( locataire_id );

      -- pas cloturable
    if date_fin_bail is not null then
    	raise notice 'CLOTURABLE- Forçage régularisation pour bail en cours : %', date_fin_bail;
		est_finale = true;
      -- WORK Here ! -- montant not null ! -- insert into regularisation () values ();
    else
      raise notice 'NON CLOTURABLE - Forçage régularisation pour bail en cours : %', date_fin_bail;
     est_finale = false;
    end if; 
   
	INSERT INTO regularisation ( fk_colocataire, ts_date_regularisation, total_charges_provisionnees, total_charges_reelles_individuelles, est_finale, est_forcee, note ) 
	VALUES 
	( locataire_id, date_regul, calcul_provisions_payees( locataire_id, cas_calcul_provision, date_regul::text ), montant, est_finale, true, '' );

	return montant;
  end if;
 
 
  -- crea REGUL
  -- on crée la régularisation temporaire / manque : total_charges_reelles / total_global_ind
  insert into regularisation ( fk_colocataire, ts_date_regularisation, total_charges_provisionnees, est_finale) values
  ( locataire_id, date( now() ), provision_paye, regularisation_est_cloturable ) returning id into id_regularisation;
    
    
  -- boucle sur les types de charge `obligatoires`
  FOREACH v IN ARRAY types_charges_provisionnees
  LOOP
  
    d_current = date_debut_iteration;
   date_max = date_fin_iteration;
    
    LOOP -- boucle sur la période ( date debut --- date fin )
    	select nb_colocataires_present( d_current ) into nb_loc;
		
    	raise notice 'NB LOCATAIRE : %', nb_loc;
        select montant_journalier into montant_j from charges where d_current::date <@ periode::daterange and fk_type_charge = v;
         
        if found then      
          total_reel = total_reel + montant_j;
          montant_ind_j = montant_j / nb_loc; -- on divise le montant de la charge par le nb de locataires du jour
          montant_ind_total = montant_ind_total + montant_ind_j;
          raise notice 'DATE MAX : %', date_max;
     	  raise notice 'MJ ........ %', montant_j;
     	  raise notice 'Montant Ind J ........ %', montant_ind_j;
      	  raise notice 'Montant Ind Total ........ %', montant_ind_total;
       	  raise notice 'Montant Total Réel ........ %', total_reel;
     	  raise notice 'TYPE CHARGE : %, DATE courante: %, date debut iter : %, date fin iter : %', v, d_current, date_debut_iteration, date_fin_iteration;
        else
          date_max = d_current;
          raise notice 'DATE MAX : %', date_max;
          exit;
        end if;
 
       EXIT when d_current >= date_fin_iteration;

        d_current = d_current + 1;
      END LOOP; -- sur période
      
      
      -- si on a une date arret > date debut iteration, on peut ajouter la ligne regul
       if date_max is not null and date_max > date_debut_iteration then
	       raise notice 'LIGNE REGUL INSERT';
	        insert into ligne_regularisation( fk_regularisation, fk_type_charge, montant_total, montant_individuel, ts_date_arret ) 
	        values  ( id_regularisation, v, total_reel, montant_ind_total, 
	          case when total_reel = 0::money 
	            then ( select max( upper( periode )) as r from charges where fk_type_charge = v )   
	            else date_max
	          end
	        );

      end if;
      
      total_reel = 0;
      montant_ind_total = 0;
      date_max = null;
     
     
  END LOOP; -- sur types de charge 
  
  -- recherche de type de charges exceptionnelles

  select sum( montant_total), sum( montant_individuel ) into total_global, total_global_ind from ligne_regularisation where fk_regularisation = id_regularisation;
  
  montant_regul = total_global - total_global_ind;
  update regularisation set 
 	total_charges_reelles_individuelles = montant_regul,
	total_charges_reelles_globalles = total_global
  where id = id_regularisation;
 
  if regularisation_est_cloturable then
	UPDATE colocataire set est_charge_cloture = true where id = locataire_id;
  end if;
  
 
    raise notice 'TOTAL GLOBAL: %', total_global; 
    raise notice 'TOTAL GLOBAL INDIVIDUALISE : %', total_global_ind; 
    raise notice 'PROVISION REGLEE : %', provision_paye;
    raise notice 'A REGLER : %', montant_regul;
    raise notice 'DATE MAX : %', date_max;
   
	select max( credit_bailleur_sur_provision ) into montant_regul  from regularisation where FK_COLOCATAIRE = locataire_id;

	return montant_regul;
end
$$
LANGUAGE plpgsql VOLATILE
SET search_path TO 'test'
SECURITY DEFINER;


truncate test.regularisation cascade;
truncate test.ligne_regularisation cascade;
truncate test.charges cascade;


select verifier_regularisation_existe( 1 );
select calcul_provisions_payees( 1, 2, date( now() )::text );
select charges_sont_cloturables( 1 );
select date_fin_bail ( 1 );
select nb_colocataires_present( '2024-05-25' );
select appel_de_charge( 1, true, 1200 );
select appel_de_charge( 5, true, 1200 );
select appel_de_charge( 4 );


table test.regularisation ;
table test.ligne_regularisation ;
table test.charges;
table test.colocataire;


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
select '[2022-01-05,2022-01-08)'::daterange << '[2022-01-15,2022-02-15)'::daterange;
select not '[2022-02-05,2022-02-08)'::daterange -|- '[2022-01-15,2022-02-15)'::daterange;

select '[2022-10-04,2023-08-22)'::daterange = '[2022-10-04,2023-04-22)'::daterange;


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
reset search_path;

