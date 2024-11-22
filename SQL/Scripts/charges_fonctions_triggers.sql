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


CREATE OR REPLACE FUNCTION date_fin_periode( d date )
RETURNS date AS
$$
 declare
   date_fin_periode date;
 begin
  -- cf pg function upper_inf() ..... like infinity
   -- select upper( periode_occupation ) INTO date_fin_bail from colocataire where id = locataire_id;
   
   return date_fin_d;
 end
$$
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


CREATE OR REPLACE FUNCTION calcul_charges_provisionnees( d date )
RETURNS integer AS
$$
 declare
   charges_provisionnees integer;
 begin
  -- si bail terminé : calcul sur la période debut_bail, fin_bail
  -- sinon bail en cours :
    -- regularisation inexistante :
      -- date début régul = debut_bail
      -- date fin régul   = 
    -- régularisation existante :
      -- 
   select ( 
      provision_charge_mensuelle * extract( month from age ( upper(periode_occupation), lower(periode_occupation)))
    ) + ( 
      provision_charge_mensuelle * extract( day from age( upper(periode_occupation), lower(periode_occupation ) ) ) / 30.5 ) 
    INTO charges_provisionnees from colocataire  where id = locataire_id;
   
   return nb_colocataires;
 end
$$
LANGUAGE plpgsql
SECURITY DEFINER;


CREATE OR REPLACE FUNCTION appel_de_charge( locataire_id integer )
RETURNS money AS
$$
 declare
  nb_loc int;
  id_regularisation int;
  regularisation_existe boolean;
  regularisation_est_finale boolean := true;
  date_debut_bail date;
  date_fin_bail date;
  d_current date;
  date_debut_periode_globale date;
  date_fin_periode_globale date;
  date_debut_periode_eau date;
  date_fin_periode_eau date;
  date_debut_periode_elec date;
  date_fin_periode_elec date;
  date_debut_periode_gaz date;
  date_fin_periode_gaz date;
  date_max_eau date;
  date_max_gaz date;
  date_max_elec date;
  date_regul date;
  total_eau money := 0;
  total_elec money := 0;
  total_gaz money := 0;
  total_eau_ind money := 0;
  total_elec_ind money := 0;
  total_gaz_ind money := 0;
  total_global money := 0;
  total_global_ind money := 0;
  eau_ind_j money := 0;
  elec_ind_j money := 0;
  gaz_ind_j money := 0;
  montant_tmp money;
  montant_regul money;
  provision_paye money;
 begin
  select lower ( periode_occupation ) INTO date_debut_bail from colocataire where id = locataire_id;
  
  
  regularisation_existe := verifier_regularisation_existe( locataire_id );
  date_fin_bail := date_fin_bail ( locataire_id );
  
  
  if date_fin_bail is not null then
    -- si le bail est fini, on peut calculer le montant des provisions versées.
    raise notice 'OK - Bail Achevé : %', date_fin_bail;
    
    if regularisation_existe then
    -- TODO !
    raise notice 'Regularisation trouvee';
    raise notice 'une cloture de charge est elle possible ?';
      -- crea periode ( date_derniere_regule, date_fin_bail )
      
      
    -- impacte les dates de début de calcul de charge
    -- date_debut_periode := date_derniere_regularisation;
    else
      raise notice 'Regularisation non trouvee';
      raise notice 'calcul de la première regularisation en cours';
      
      date_debut_periode_globale := date_debut_bail;
      
      d_current = date_debut_bail;
      
      -- calcul des charges provisionnees
      select ( provision_charge_mensuelle * extract( month from age ( upper(periode_occupation), lower(periode_occupation)))) + ( provision_charge_mensuelle * extract( day from age( upper(periode_occupation), 
      lower(periode_occupation ) ) ) / 30.5 ) into provision_paye from colocataire where id = locataire_id;

      LOOP 
        d_current = d_current + 1;
        select nb_colocataires_present( d_current ) into nb_loc;
  
        -- eau
        if date_max_eau is null then
          select montant_journalier into montant_tmp from charges where d_current::date <@ periode::daterange and fk_type_charge = 1;
          if found then
            total_eau = total_eau + montant_tmp;
            eau_ind_j = montant_tmp / nb_loc;
            total_eau_ind = total_eau_ind + eau_ind_j;
          else
            date_max_eau = d_current;
          end if;
       end if;
      
        -- calcul gaz
        if date_max_gaz is null then
          select montant_journalier into montant_tmp from charges where d_current::date <@ periode::daterange and fk_type_charge = 2;
          if found then
            total_gaz = total_gaz + montant_tmp;
            total_gaz_ind = total_gaz / nb_loc;
          else
            date_max_gaz = d_current;
          end if;
        end if;
      
        -- calcul elec
        if date_max_gaz is null then
          select montant_journalier into montant_tmp from charges where d_current::date <@ periode::daterange and fk_type_charge = 3;
          if found then
            total_elec = total_elec + montant_tmp;
            total_elec_ind = total_elec / nb_loc;
          else
            date_max_elec = d_current;
          end if;
        end if;
        
        exit when d_current >= date_fin_bail;
      END LOOP;
      
      total_global = total_eau + total_gaz + total_elec;
      total_global_ind = total_eau_ind + total_gaz_ind + total_elec_ind;
      montant_regul = total_global_ind - provision_paye;
      
      --
      -- REGULARISATION
      -- La boucle principale exécutée, on connaît les dates d'arrêt pour chaque type de facture.
      if date_max_elec is not null OR date_max_eau is not null OR date_max_gaz is not null then 
        regularisation_est_finale = false;
      end if;
    
      -- on crée la régularisation temporaire
      -- fonction enregistrer_regularisation ? YYY
      insert into regularisation ( fk_colocataire, est_finale, ts_date_regularisation, total_charges_provisionnees, total_charges_reelles ) values
      ( locataire_id, regularisation_est_finale, date( now() ), provision_paye, total_global_ind ) returning id into id_regularisation;
      
      if date_max_eau is not null then
        insert into ligne_regularisation( fk_regularisation, fk_type_charge, montant_total, montant_individuel, ts_date_arret ) values 
        ( id_regularisation, 1, total_eau, total_eau_ind, date_max_eau );
      end if;
      
      if date_max_gaz is not null then
        insert into ligne_regularisation( fk_regularisation, fk_type_charge, montant_total, montant_individuel, ts_date_arret ) values 
        ( id_regularisation, 2, total_gaz, total_gaz_ind, date_max_gaz );
      end if;
      
      if date_max_elec is not null then
        insert into ligne_regularisation( fk_regularisation, fk_type_charge, montant_total, montant_individuel, ts_date_arret ) values 
        ( id_regularisation, 3, total_elec, total_elec_ind, date_max_elec );
      end if;
    
      raise notice 'TOTAL EAU : %', total_eau;
      raise notice 'TOTAL EAU INDIVIDUALISE : %', total_eau_ind;
      raise notice 'TOTAL GAZ : %', total_gaz;
      raise notice 'TOTAL GAZ INDIVIDUALISE : %', total_gaz_ind; 
      raise notice 'TOTAL ELEC : %', total_elec;
      raise notice 'TOTAL ELEC INDIVIDUALISE : %', total_elec_ind;
      raise notice 'TOTAL GLOBAL: %', total_global; 
      raise notice 'TOTAL GLOBAL INDIVIDUALISE : %', total_global_ind; 
      raise notice 'PROVISION REGLEE : %', provision_paye;
      raise notice 'A REGLER : %', montant_regul;
      raise notice 'DATE MAX EAU : %', date_max_eau;
      raise notice 'DATE MAX GAZ : %', date_max_gaz;
      raise notice 'DATE MAX ELEC : %', date_max_elec;
 
     end if;
  else
    -- TODO !
    raise notice 'KO - Bail En Cours.';
    date_regul = now();
    -- on peut calculer le montant des provisions versées jusqu'à la date de la régularisation.
    -- dans ce cas, les provisions sont recalculer à chaque appel de charge.
    -- Opérer la régularisation
      -- date max régularisation
    
    -- Ajouter les infos dans la table régularisation
  end if;
    
    
   --select count(*) INTO regularisation_existe from regularisation where fk_colocataire = locataire_id;
   
   return 100.00;
 end
$$
LANGUAGE plpgsql
SECURITY DEFINER;


select calculer_regularisation( 3 ); 