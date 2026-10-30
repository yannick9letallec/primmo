#/bin/bash

echo "1 - LOCATIONS ACTIVES ..."
sql_location='
	select 
		l.id, 
		p.nom, 
		p.prenom 
	from location l 
	inner join personas p 
	on p.id = l.fk_personas 
	where coalesce( date_liberation_paiement, upper( periode_occupation ) ) is null;'

# LOOP 1
psql -Uyannick -dprimmo_yannick -q -c "SET search_path TO primmo,public;" -c "${sql_location}" -tA | while IFS='|' read -r id_location nom prenom; do

	
	echo "$id_location : $prenom $nom"

	sql_loyer="
		select 
			id,
			loyer_complet
		from loyers_periodes_reference
		where
			fk_location = ${id_location}
		and
			periode <= extraire_periode_from_date( current_date )
		and 
			est_periode_due = true
		and
			est_periode_reglee = false;"
	 
	# LOOP 2
	psql -Uyannick -dprimmo_yannick -q -c "SET search_path TO primmo,public;" -c "${sql_loyer}" -tA | while IFS='|' read -r id loyer_complet; do

		read -r -p "Valider le loyer id : $id ? [o/n] : " reponse </dev/tty

		if [[ $reponse == "o" ]] then
			echo 'O'
			read -r -p "Loyer Complet : ? [o/n] : " est_loyer_complet </dev/tty
			if [[ $est_loyer_complet == "o" ]] then
				# insertion loyer complet 
				:
			else
				# insertion loyer partiel 
				read -r -p "Montant du loyer reçu : ? [ ??? € ] : " loyer_perçu </dev/tty

			fi
				
			sql_insert_loyer="insert into loyer_perçu( ts_date_rcp, montant_percu, fk_location ) values ( current_date, ${id_location} );"
			# psql -Uyannick -dprimmo_yannick -q -c "SET search_path TO primmo,public;" -c "${sql_insert_loyer}"
		else
			echo 'NOOP'
			:
			# pas de loyer à insérer ... defaut
		fi

	done

	psql -Uyannick -dprimmo_yannick -q -c "SET search_path TO primmo,public;" -c "${sql_loyer}" -tA -c "call location_gerer_paiement_defaut( ${id_location} )"

done
