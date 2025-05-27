locataire() {
		A=$(gum choose --label-delimiter=":" "Lister Tout:1" "Lister Présents:2" "Lister Anciens:3" "Lister Congés:4" "Demander Congé:5" "Annuler Demande Congé:6" "Retour:8" )


		case $A in
			1)
				echo "LISTER TOUT"
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété :" --label-delimiter=":" )
				psql -U ${PG_USER} -d $DB --csv -c "select * from ${SCHEMA}.lister_locataires( $prop_id )" | gum table > /dev/null
			;;
			2)
				echo "LISTER PRESENTS"
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété :" --label-delimiter=":" )
				psql -U ${PG_USER} -d $DB --csv -c "select * from ${SCHEMA}.lister_locataires_presents( $prop_id )" | gum table  > /dev/null

			;;
			3)
				echo "LISTER ANCIENS"
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété :" --label-delimiter=":" )
				psql -U ${PG_USER} -d $DB --csv -c "select * from ${SCHEMA}.lister_locataires_anciens( $prop_id )" | gum table > /dev/null
				
			;;
			4) 
				echo "LISTER CONGÉ ACTIFS :" 
				
				 psql -U ${PG_USER} -d $DB --csv -t -c "select concat( nom, ' ', prenom, ':', id ) from ${SCHEMA}.locataire where upper( periode_occupation ) is not null and periode_occupation @> current_date order by id" | gum table > /dev/null
				
			;;
			5)
				# or ( upper( periode_occupation ) is not null and periode_occupation @> current_date ) order by id
				loc_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( nom, ' ', prenom, ':', id ) from ${SCHEMA}.locataire where upper( periode_occupation ) is null " | gum choose --header="Affecter la demande de congé au colcoataire :" --label-delimiter=":" )

				date_fin_bail=$( gum input --placeholder "Date Fin de Bail Initiale ( YYYY-MM-DD ) ?" )
				echo -e "\t Date Fin de Bail Initiale : $date_fin_bail"

				if [ -z $date_fin_bail ]
				then
					gum style --foreground 212 --border-foreground 212 \
						--border double --align center --width 50 \
						--margin "1 2" --padding "2 4" \
						"ARRET : La date de fin de bail est vide. "
				else
					er=$( gum spin --show-error --show-stderr --title "Ecriture des modifications en cours ..." -- psql -U ${PG_USER} -d $DB -c "update ${SCHEMA}.locataire set periode_occupation = daterange( lower( periode_occupation ), '${date_fin_bail}'::date ) where id = $loc_id;" 2>&1 )

					if [ $? -eq 0 ]
					then
						confirm_action "OK : Demande Congé Enregistrée."
						
					else
						error "KO : Erreur en modifiant les données :" "$er"
					fi
					
				fi
					
			;;
			6)
				echo "ANNULER DEMANDE CONGE"
				echo -e "\t -> Baux en cours, avec congé : exprimé et annulable"
				# on suppose que si la date de fin de bail est supérieure à la date courante, alors la demande de congé est ferme et définitive.
				loc_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( nom, ' ', prenom, ':', id ) from ${SCHEMA}.locataire where upper( periode_occupation ) is not null and ( upper( periode_occupation ) >= current_date ) order by id" | gum choose --header="Quel est le locataire concerné par l'annulation de la demande de congé ?" --label-delimiter=":" )

				if [ $? -eq 0 ] 
				then
					gum confirm "Souhaitez vous poursuivre et valider l'annulation de demande de congé initiale ?"
					if [ $? -eq 1 ] 
					then
						# no ...
						:
					else
						er=$( gum spin --show-error --show-stderr --title "Ecriture des modifications en cours ..." -- psql -U ${PG_USER} -d $DB -c "update ${SCHEMA}.locataire set periode_occupation = daterange( lower( periode_occupation ), NULL ) where id = $loc_id;" 2>&1 )

						if [ $? -eq 0 ]
						then
							confirm_action "OK : Demande Congé Annulée."
							
						else
							error "KO : Erreur en modifiant les données :" "$er"
						fi
					fi
				else
					error "KO : Aucun locataire éligible pour annuler une demande de congé."
				fi
					
			;;
			7) # "Régulariser les charge:7" 
				echo "REGULARISER LES CHARGES ( par locataire )"
				echo -e "\t -> TODOs ...."
				echo -e "\t -> Créer / Pertinence / Clôturer ...."
					
			;;
			8)
				exec "$0"
				;;
		esac

		# to end cases
		exec "$0"
}
