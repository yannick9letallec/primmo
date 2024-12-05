CREATE OR REPLACE FUNCTION f_trg_charges_insert()
RETURNS TRIGGER AS
$$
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
SECURITY DEFINER;

-- QUERY TRUNCATED
CREATE OR REPLACE FUNCTION verifier_regularisation_existe( locataire_id integer )
RETURNS boolean AS
$$
 declare
   regularisation_existe boolean;
 begin
   select count(*) INTO regularisation_existe from regularisation where fk_colocataire = locataire_id;
   
   return regularisation_existe::boolean;
 end
$$
LANGUAGE plpgsql
PARALLEL SAFE
SECURITY DEFINER;


-- QUERY TRUNCATED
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
SECURITY DEFINER;


CREATE OR REPLACE FUNCTION nb_colocataires_present( d date )
RETURNS integer AS
$$
 declare
   nb_colocataires integer;
 begin
   select count(*) INTO nb_colocataires from colocataire where d::date <@ periode_occupation::daterange;
   
   return nb_colocataires;
 end
$$
LANGUAGE plpgsql
SECURITY DEFINER;


CREATE OR REPLACE FUNCTION calcul_date_max_regul( id_locataire int, d_regul date )
RETURNS date AS
$$
 declare
   d date;
 begin
 /*
    select min( lower( periode ))
    INTO d 
    from charge
    where 
      la date d de regul est comprise dans tous les / chaque interval de periode de charges recherchées
      la date d est maximale
      la date d est comparée a l''argument d_regul
   
   return d;
   */
 end
$$
LANGUAGE plpgsql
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
SECURITY DEFINER;


DROP FUNCTION IF EXISTS calcul_provisions_payees;

-- TO DO :
  -- TO FACTORIZZ  !
CREATE OR REPLACE FUNCTION calcul_provisions_payees( locataire_id integer, cas integer, d_regul_new text DEFAULT '' )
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
  
          select provision_charge_mensuelle * ( extract( years from age ( d_regul_new, d_regul_old ) ) * 12 )
            +
            ( provision_charge_mensuelle * extract( month from age ( d_regul_new, d_regul_old ) ) )
            +
            ( ( provision_charge_mensuelle / 30.5 ) * extract( day from age( d_regul_new, d_regul_old ) ) ) 
          into m
          from colocataire  where id = locataire_id;
          
        -- 4 - ancienne date de regul ... fin_bail
        when cas = 4 then
          if ( select upper( periode_occupation ) from colocataire where id = locataire_id ) is null then
            raise exception 'CAS 1 : date_fin_bail KO.';
          end if;
          
          d_regul_old = lire_derniere_date_regul( locataire_id );
          
          select provision_charge_mensuelle * ( extract( years from age ( upper( periode_occupation ), d_regul_old ) ) * 12 )
            +
            ( provision_charge_mensuelle * extract( month from age ( upper( periode_occupation ), d_regul_old ) ) )
            +
            ( ( provision_charge_mensuelle / 30.5 ) * extract( day from age( upper( periode_occupation ), d_regul_old ) ) ) 
          into m
          from colocataire  where id = locataire_id;
        
      end case;
      -- calcul 100% des provisions restantes dans le cas d'une fin de bail.   
   return m;
 end
$$
LANGUAGE plpgsql
security
DEFINER;


-- QUERY TRUNCATED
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
  date_debut_pdaeriode_eau date;
  date_fin_periode_eau date;
  date_debut_periode_elec date;
  date_fin_periode_elec date;
  date_debut_periode_gaz date;
  date_fin_periode_gaz date;
  date_max date;
  date_regul date;
  date_max_regul date;
  total money := 0;
  total_ind money := 0;
  total_global money := 0;
  total_global_ind money := 0;
  montant_ind_j money := 0;
  montant_ind_total money := 0;
  montant_tmp money;
  montant_regul money := 0;
  cas_calcul_provision integer;
  provision_paye money;
  types_charges_provisionnees integer[] = ARRAY[ 1, 2, 3 ];
 begin
 -- DEPART
  date_regul = now();
  
  -- possible si fin de bail
  if est_forcee then
    -- crée la régul sans autre calcul.
    -- montant
    date_fin_bail := date_fin_bail ( locataire_id );
      -- pas cloturable
    if date_fin_bail is not null then
      raise notice 'OK - Forçage régularisation pour bail en cours : %', date_fin_bail;
      -- WORK Here ! -- montant not null ! -- insert into regularisation () values ();
    else
      raise exception 'KO - Forçage régularisation pour bail en cours.';
    end if; 
  end if;
  
  regularisation_est_cloturable = charges_sont_cloturables( locataire_id );
  regularisation_existe := verifier_regularisation_existe( locataire_id );
    
  select lower ( periode_occupation ) INTO date_debut_bail from colocataire where id = locataire_id;
  select upper ( periode_occupation ) INTO date_fin_bail from colocataire where id = locataire_id;  
  select max( ts_date_regularisation ) into date_derniere_regularisation from regularisation where fk_colocataire = locataire_id; 
  --select count(*) INTO regularisation_existe from regularisation where fk_colocataire = locataire_id;
  
  if not regularisation_existe and regularisation_est_cloturable then
    raise notice 'Regularisation Non Trouvee & Charges Cloturables';
    date_debut_iteration := date_debut_bail;
    date_fin_iteration := date_fin_bail;
    cas_calcul_provision = 1;
    
  elsif not regularisation_existe and not regularisation_est_cloturable then
    raise notice 'Regularisation Non Trouvee & Charges Non Cloturables';
    date_debut_iteration := date_debut_bail;
    date_fin_iteration = date_regul;
    cas_calcul_provision = 2;
    
  elsif regularisation_existe and not regularisation_est_cloturable then
    raise notice 'Regularisation Trouvee & Charges Non Cloturables';
    date_debut_iteration := date_derniere_regularisation;
    date_fin_iteration = date_regul;
    cas_calcul_provision = 3;
    
  elsif regularisation_existe and regularisation_est_cloturable then
    raise notice 'Regularisation Trouvee & Charges Cloturables';
    date_debut_iteration := date_derniere_regularisation;
    date_fin_iteration := date_fin_bail;
    cas_calcul_provision = 4;
  
  else
    raise exception 'KO - Cas Impossible';
  end if;
  
  provision_paye = calcul_provisions_payees( locataire_id, cas_calcul_provision, date_regul::text );

  -- crea REGUL
  -- on crée la régularisation temporaire / manque : total_charges_reelles / total_global_ind
  insert into regularisation ( fk_colocataire, ts_date_regularisation, total_charges_provisionnees, est_finale) values
  ( locataire_id, date( now() ), provision_paye, regularisation_est_finale ) returning id into id_regularisation;
    
    
  -- boucle sur les types de charge `obligatoires`
  FOREACH v IN ARRAY types_charges_provisionnees
  LOOP
  
    d_current = date_debut_iteration;
  
    
    LOOP -- boucle sur la période ( date debut --- date fin )
      select nb_colocataires_present( d_current ) into nb_loc;
      
      if date_max is null then
        select montant_journalier into montant_tmp from charges where d_current::date <@ periode::daterange and fk_type_charge = v;
         
        if found then
          -- raise notice 'TYPE CHARGE : %, DATE : %', v, d_current;
          
          total = total + montant_tmp;
          montant_ind_j = montant_tmp / nb_loc; -- on divise le montant de la charge par le nb de locataires du jour
          montant_ind_total = montant_ind_total + montant_ind_j;
        raise notice 'MJ ........ %', montant_ind_total;
        else
          date_max = d_current;
          exit;
        end if;
       end if;
 
       EXIT when d_current >= date_fin_iteration;

        d_current = d_current + 1;
      END LOOP; -- sur période
   
--   raise notice 'DATE MAX : %', date_max;
   
      -- on peut ajouter la ligne regul
      if date_max is not null then
       raise notice 'LIGNE REGUL INSERT';
        insert into ligne_regularisation( fk_regularisation, fk_type_charge, montant_total, montant_individuel, ts_date_arret ) values 
        ( id_regularisation, v, total, montant_ind_total, 
          case when total = 0::money 
            then ( select max( upper( periode )) as r from charges where fk_type_charge = v )   
            else date_max
          end
        );
      end if;
      
      date_max = null;
      total = 0;
      montant_ind_total = 0;
  END LOOP; -- sur types de charge 
  
  -- recherche de type de charges exceptionnelles

  select sum( montant_total), sum( montant_individuel ) into total_global, total_global_ind from ligne_regularisation where fk_regularisation = id_regularisation;
  
  montant_regul = total_global_ind;
  update regularisation set total_charges_reelles_individuelles = montant_regul where id = id_regularisation;
  
  -- REGULARISATION EST FINALE ?
  -- La boucle principale exécutée, on connaît les dates d'arrêt pour chaque type de facture.
  /*
  if date_max_elec is not null OR date_max_eau is not null OR date_max_gaz is not null then 
    regularisation_est_finale = false;
  end if;
  */
  
    raise notice 'TOTAL GLOBAL: %', total_global; 
    raise notice 'TOTAL GLOBAL INDIVIDUALISE : %', total_global_ind; 
    raise notice 'PROVISION REGLEE : %', provision_paye;
    raise notice 'A REGLER : %', montant_regul;
    raise notice 'DATE MAX : %', date_max;
   
  return montant_regul;
 end
$$
LANGUAGE plpgsql
SECURITY DEFINER;

--select appel_de_charge( 6 );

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

