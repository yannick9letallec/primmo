drop function if exists regularisation_report( int );
create or replace function regularisation_report( p_id_location int )
RETURNS void as $$
begin 
	-- VUE REGULARISATION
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
	where l.id = p_id_location ;
	
	-- VUE LIGNE REGULARISATION
	select 
		distinct lr.fk_type_charge,
		tc.label,
		lr.montant_total as "Montant Global sur Période Locative",
		lr.montant_individuel as "Montant Individuel sur Période Locative",
		jsonb_pretty( lr.details ) as Commentaire
	from ligne_regularisation lr
		inner join regularisation r on r.id = lr.fk_regularisation
		inner join type_charge tc on lr.fk_type_charge = tc.id
		left outer join charges c on c.fk_type_charge = tc.id and c.fk_location = r.fk_location 
	where r.fk_location = p_id_location ;
end
$$ language plpgsql set search_path to primmo security definer stable parallel safe strict;