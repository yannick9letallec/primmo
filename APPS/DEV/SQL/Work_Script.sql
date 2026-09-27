SET search_path TO primmo, document;

select * FROM primmo.appel_de_charge( 9, est_reelle => false );
select * FROM primmo.appel_de_charge_reel( 9 );
SELECT primmo.regularisation_est_presente( 7 );
SELECT primmo.regularisation_est_pertinente( 7 );


truncate primmo.regularisation cascade;
truncate primmo.ligne_regularisation cascade;
truncate primmo.charges RESTART IDENTITY CASCADE ;
truncate primmo.locataire cascade;

table primmo.locataire;
table primmo.charges;
table primmo.type_charge;
table primmo.regularisation;
table primmo.regularisation_statut;
table primmo.ligne_regularisation;
table primmo.ligne_regularisation_type;

DELETE FROM primmo.regularisation WHERE id=27;
update primmo.locataire SET est_charge_cloturable = FALSE, est_charge_cloture = FALSE WHERE id = 1 ;

select regularisation_est_presente( 1 );
select calcul_provisions_payees( 6 );
select regularisation_est_cloturable( 1 );
select regularisation_obtenir_derniere_date( 2 );
select date_fin_bail ( 2 );
select nb_locataires_present( '2024-05-25' );
select appel_de_charge( 1, true, 1200 );
select appel_de_charge( 5, true, 1200 );
select primmo.regularisation_est_pertinente( 7 );

select primmo.regularisation_creer_pour_locataire( 9 );


SELECT primmo.periodes_vacance();

SELECT * FROM primmo.periodes_vacance() p
INNER JOIN primmo.bien_nb_baux() n 
ON p.chambre_id = n.id_bien;

SELECT chambre_id, unnest( vacances ) FROM primmo.periodes_vacance() p;

SELECT 
	*,
	( NB_jours_commun::numeric( 10, 2 ) / NB_jours_total::numeric( 10, 2 ) )::NUMERIC( 10, 4 ) * 100 AS pourcentage_effectif
	--, ntile( 3 ) OVER ( PARTITION BY NB_jours_commun ORDER BY NB_jours_commun ASC ) AS "WF" // add a window function ?
from primmo.bilan_occupation( 7 ) AS ( NB_jours_total int, effectif int, NB_jours_commun int )
ORDER BY pourcentage_effectif DESC, effectif asc;

SELECT upper( periode ) FROM charges WHERE fk_type_charge = 1;


		SELECT ts_date_arret FROM ligne_regularisation AS lr 
		WHERE fk_regularisation = (
			SELECT max( id ) FROM regularisation WHERE fk_locataire = 5
		) AND fk_type_charge = 3;


select exists( select count(*) as c from regularisation where fk_locataire = 1 having count(*) > 0);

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

select regularisation_obtenir_derniere_date( 6 );
*/

SELECT * from regularisation AS r 
INNER JOIN ligne_regularisation AS lr ON r.id = lr.fk_regularisation 
WHERE r.fk_locataire = 5
ORDER BY r.id DESC;  /* non-recursive statement */

INSERT INTO charges ( fk_type_charge, date_emission, periode, montant ) VALUES
    ( 1, '2024-10-15', '[2024-09-30,2024-11-11)', 1225.87 );

select daterange( min( lower( periode ) ), max( upper( periode ) ) ) from charges where EST_FRACTIONNABLE;
SELECT '2025-01-01'::date > '2024-11-30'::date;
TABLE locataire;
TABLE charges;
TABLE regularisation;
TABLE ligne_regularisation;
select primmo.regularisation_est_cloturable( 2 );
select primmo.regularisation_est_pertinente( 1 );
SELECT EXISTS ( SELECT id FROM locataire AS c WHERE id = 1 );
   

/*
 * LARGE OBJECT :
 * DELETES ALL
 *
 */
DO $$ 
DECLARE 
    lo_id OID;
BEGIN
    FOR lo_id IN (SELECT loid FROM pg_largeobject ) 
    LOOP
        PERFORM lo_unlink(lo_id);
    END LOOP;
END $$;


select lo_import( 'CHARGES/Scripts/TEST/Files/FACTURES/GAZ/1448084050842905154.jpg' );

@set montant=2001
@set type_charge=2
@set date_emission='2020-01-01'
@set periode_debut='2026-01-01'
@set periode_fin='2026-01-31'


INSERT INTO primmo.charges ( fk_type_charge, date_emission, periode, montant, note ) VALUES ( ${type_charge}, ${date_emission}, daterange( ${periode_debut}, ${periode_fin}, '[)' ), ${montant}, ${COMMENT} );


 '${periode_debut}'::date, '${periode_fin}'::date 
 
 
 SELECT 
	nom,
	prenom, 
	lower( periode_occupation ) AS "Début Bail",
	upper( periode_occupation ) AS "Fin Bail",
	montant_caution AS "Montant Caution",
	loyer_charges AS "Provision Mensuelle",
	primmo.total_provisions_payees_a_date( id )::money AS "Total Provisions Payées",
	primmo.total_loyer_payes_hc_a_date( id )::money AS "Total Loyers Payés",
	primmo.verbose_duration_bail( id ) AS "Durée du Bail",
	est_charge_cloturable AS  "Charges Cloturables ?", 
	est_charge_cloture AS "Charges Cloturées ?"
FROM
	:env_for_charges.locataire
WHERE id = :id_locataire
ORDER BY lower( periode_occupation );
	

\qecho 'Bilan occupation de la colocation :'

EXPLAIN SELECT 
	*,
	( NB_jours_commun::numeric( 10, 2 ) / NB_jours_total::numeric( 10, 2 ) )::NUMERIC( 10, 2 ) * 100 AS pourcentage
from primmo.bilan_occupation( 1 ) AS ( NB_jours_total int, effectif int, NB_jours_commun int )
ORDER BY pourcentage DESC, effectif asc;
 
 
UPDATE primmo.locataire SET periode_occupation = daterange( lower( periode_occupation ), NULL, '[)' ) WHERE id = 10;
UPDATE primmo.locataire SET periode_occupation = daterange( lower( periode_occupation ), '2025-05-01', '[)' ) WHERE id = 10;
UPDATE primmo.locataire SET periode_occupation = daterange( lower( periode_occupation ), '2025-04-01', '[)' ) WHERE id = 10;

SELECT nom, prenom, periode_occupation, note FROM primmo.locataire WHERE id = 10;
SELECT  '2025-04-01'::date > current_date; 


elect config -> 'bailleur_adresse' as ad                                                                                                                                                                                          │
                        from primmo.locataire l                                                                                                                                                                                               │
                        inner join primmo.actif a on l.fk_actif = a.id                                                                                                                                                                        │
                inner join primmo.bien b on a.fk_bien = b.id                                                                                                                                                                                  │
                where l.id = 10;                                                                                                                                                                                                            │

DO 
LANGUAGE plpgsql
$$
declare 
	a text;
	b text;
	c text;
begin
select config -> 'bailleur_adresse' as ad,
config -> 'quittance_lieux' as ql,
config -> 'bailleur_denomination_sociale' as db
into a, b, c
from primmo.locataire l
inner join primmo.actif a on l.fk_actif = a.id
inner join primmo.bien b on a.fk_bien = b.id
where l.id = 10;  

raise notice '%, %, %', a, b, c;
END $$;

DROP FUNCTION IF EXISTS primmo.a_virer(  ) CASCADE;
CREATE OR REPLACE FUNCTION primmo.a_virer( )
RETURNS void AS
$$
declare 
	a text;
	b text;
	c text;
begin
	select config -> 'bailleur_adresse' as ad,
	config -> 'quittance_lieux' as ql,
	config -> 'bailleur_denomination_sociale' as db
	into a, b, c
	from primmo.locataire l
	inner join primmo.actif a on l.fk_actif = a.id
	inner join primmo.bien b on a.fk_bien = b.id
	where l.id = 10;  
	
	raise notice '%, %, %', a, b, c;
END 
$$
LANGUAGE plpgsql PARALLEL SAFE SET search_path TO 'primmo' SECURITY DEFINER;
reset search_path;


CREATE OR REPLACE procedure primmo.a_virer( )
AS
$$
declare 
	a text;
	b text;
	c text;
begin
	select config -> 'bailleur_adresse' as ad,
	config -> 'quittance_lieux' as ql,
	config -> 'bailleur_denomination_sociale' as db
	into a, b, c
	from primmo.locataire l
	inner join primmo.actif a on l.fk_actif = a.id
	inner join primmo.bien b on a.fk_bien = b.id
	where l.id = 10;  
	
	raise notice '%, %, %', a, b, c;
END 
$$
LANGUAGE plpgsql;
reset search_path;
CALL primmo.a_virer();


WITH loc AS (
	select 
		l.id,
		nom, 
		prenom,
		count( q.id ) nb_quittance,
		max( q.periode_couverte )  derniere_quittance
	from primmo.locataire l
	LEFT OUTER JOIN primmo.quittance q
	ON q.fk_locataire = l.id
	GROUP BY l.id
	order by id
) SELECT 
	l.id,
	l.nom,
	CASE WHEN nb_quittance = 0 THEN 
		'QUITTANCABLE ! Aucune Quittance trouvée'
	ELSE 
		CASE WHEN primmo.quittance_periode_arret( l.id ) = derniere_quittance THEN 
				concat( 'A jour. ', 'NB Quittance(s) : ', nb_quittance )
			WHEN primmo.quittance_periode_arret( l.id ) > derniere_quittance THEN
				concat( 'QUITTANCABLE !. NB Quittance(s) : ', nb_quittance, '. Dernière en date : ', derniere_quittance )
			ELSE
				'Functionnal Error. Improvable Business Rule  Design'
			END 
	END AS Statut 
FROM loc l;

			
SELECT primmo.quittance_periode_arret( 1 )

SELECT to_char( '2025-04-01'::date, 'YYYY-MM' ) 


	select 	
		get_bailleur_adresse( 1 ),
		config -> 'bailleur_denomination_sociale',
		config -> 'quittance_lieux',
		dg.contenu
		-- config ->> 'quittance_tpl'
	into adresse_bailleur, bailleur_denomination, lieux_quittance, quittance_tpl 
	from compte_parametres cp, document_gabarit dg, location l
	inner join actif a on l.fk_actif = a.id 
	inner join bien b on a.fk_bien = b.id
	where l.id = location_id and dg.label = 'quittance_tpl';  
	
	
	
	INSERT INTO map_actif_gestionnaire( fk_gestionnaire, fk_actif ) VALUES ( 51, 1);
	
	
/*
 * update quittance template 
 * 
 */
 


-- WIP 


--
-- TEST DATA
--
-- > IMPAYE ( J. Dubien )

-- IMPAYE : boucle qui incrémente les loyers de J. Dubien
insert into loyers_percus ( montant_percu, fk_location ) values ( 0, 33 );

DO
$$
declare
	date_debut_bail date;
	montant_loyer_total numeric( 10,2 );
	montant_loyer_hc numeric( 10,2 );
	montant_charge numeric( 10,2 );
	work_date date = date_debut_bail;
begin
	select 
		lower( periode_occupation ),
		loyer_complet,
		loyer_menseul_hc,
		loyer_charges
	into date_debut_bail, montant_loyer_total, montant_loyer_hc, montant_charge
 	from location where fk_personas = 33;

	WHILE work_date < current_date LOOP
		insert into loyers_percus ( montant_percu, periode_annee, periode_mois, montant_hc, charges ) values
		( montant_loyer_total, extract( year from work_date ), extract( month from work_date ), montant_loyer_hc, montant_charge );

		work_date = date_add( work_date, inteval '1 month' );
	END LOOP;
end $$;


-- > Impayé : 
	Attoumane 07/2026 & regul en aout
	Dubien 07/2026  - paiment 280 € ( 20/07/2026 ) ( manque 170 € )
					- aout loyer reglé 100 %
					
					
	select * from provisionnement;

	
insert into loyers_percus ( fk_location, ts_date_rcp, montant_percu, periode, montant_hc, charges, nb_jours_consommes ) values
( 33, '2026-07-08', 0, '2026_07', 0, 0, lire_dernier_jour_du_mois( DATE'2026-07-05' ) );

insert into loyers_percus ( fk_location, ts_date_rcp, montant_percu, periode, montant_hc, charges, nb_jours_consommes ) values
( 33, '2026-07-22', 280, '2026_07', 0, 0, lire_dernier_jour_du_mois( DATE'2026-07-05' ) );

insert into loyers_percus ( fk_location, ts_date_rcp, montant_percu, periode, montant_hc, charges, nb_jours_consommes ) values
( 33, '2026-08-04', 450, '2026_08', 0, 0, lire_dernier_jour_du_mois( DATE'2026-08-05' ) );

insert into loyers_percus ( fk_location, ts_date_rcp, montant_percu, periode, montant_hc, charges, nb_jours_consommes ) values
( 33, '2026-08-05', 170, '2026_07', 0, 0, lire_dernier_jour_du_mois( DATE'2026-08-05' ) );

select lire_dernier_jour_du_mois( '2026-07-05' );


drop procedure if exists regularisation_report( int );
create or replace procedure regularisation_report( id_location int )
as $$
begin 
	select 
		concat_ws( ' ', p.nom, p.prenom ) as "Intitulé Locataire",
		b.label as "Bien occupé",
		a.label as "Actif Loué",
		lower( l.periode_occupation ) as "Début Bail",
		upper( l.periode_occupation ) as "Fin Bail",
		date( r.ts_date_regularisation ) as "Date Regularisation",
		total_charges_provisionnees as "Provisions Versées",
		total_charges_reelles_globalles as "Charges Globalles Réelles",
		total_charges_reelles_individuelles as "Charges Individuelles Réelles",
		( total_charges_reelles_individuelles / ( 
			EXTRACT( YEAR FROM age( upper( l.periode_occupation ), lower( l.periode_occupation )  )) * 12
 		 + EXTRACT( MONTH FROM age(upper( l.periode_occupation ), lower( l.periode_occupation ) )) ) )::numeric( 10, 2 ) as "Charges Individuelles Mensuelles Réelles",
		total_charges_reelles_individuelles - total_charges_provisionnees as "Reste à Charge",
		montant_caution as "Caution Versée",
		montant_caution - ( total_charges_reelles_individuelles - total_charges_provisionnees ) as "Somme à Rembourser"
	from location l
		inner join personas p on p.id = l.fk_personas
		inner join regularisation r on r.fk_location = l.id
		inner join actif a on l.fk_actif = a.id
		inner join bien b on a.fk_bien = b.id
	where l.id = 47;
	
	select 
		tc.label,
		montant_total as "Montant Global sur Période Locative",
		montant_individuel as "Montant Individuel sur Période Locative",
		jsonb_pretty( details )
	from ligne_regularisation lr
		inner join regularisation r on r.id = lr.fk_regularisation
		inner join type_charge tc on lr.fk_type_charge = tc.id
	where r.fk_location = 47;
end
$$ language plpgsql set search_path to primmo security definer stable parallel safe strict;



WITH charges_col AS (
    SELECT  
                    sum( montant ) as total, 
                    sum( montant / primmo.nb_locataires_present( 1, c.date_emission::date ) ) as total_ind,
                    jsonb_agg( jsonb_build_object( 
                    	'montant individuel', c.montant / primmo.nb_locataires_present( 1, c.date_emission::date ),
                    	'infos', note
                    	) 
                    )
            FROM charges c
            WHERE
                    fk_bien = 1
                    and fk_type_charge = 7777
                    AND daterange( '2026-01-01', '2026-09-30' ) @> c.date_emission::date 

    ) merge into ligne_regularisation as lr
            using charges_col as cc
            on lr.ts_date_arret = 'infinity'
            when not matched then
                    insert ( fk_regularisation, fk_type_charge, fk_ligne_regularisation_type, montant_total, montant_individuel ) 
            values  ( 7, 7777, 1, cc.total, cc.total_ind );
                                                
                                                