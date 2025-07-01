# TODO :
# 	lister locataire : ajourer la note !


locataire() {
		A=$( gum choose --label-delimiter=":" "Lister Tout:1" "Lister Présents:2" "Lister Anciens:3" "Lister Congés:4" "Demander Congé:5" "Annuler Demande Congé:6" "Migrer:8" "Retour:9" )


		case $A in
			1)
				echo "LISTER TOUT"
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété :" --label-delimiter=":" )
				psql -U ${PG_USER} -d $DB --csv -tc "SELECT nom, prenom, debut_bail, fin_bail, label_actif FROM ${SCHEMA}.lister_locataires( $prop_id )" | gum table --columns='NOM,PRENOM,DEBUT BAIL, FIN BAIL,ACTIF' > /dev/null
			;;
			2)
				echo "LISTER PRESENTS"
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété :" --label-delimiter=":" )
				psql -U ${PG_USER} -d $DB --csv -tc "select nom, prenom, debut_bail, label_actif from ${SCHEMA}.lister_locataires_presents( $prop_id )" | gum table --columns='NOM,PRENOM,DEBUT BAIL,ACTIF'  > /dev/null

			;;
			3)
				echo "LISTER ANCIENS"
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété :" --label-delimiter=":" )
				psql -U ${PG_USER} -d $DB --csv -tc "select nom, prenom, debut_bail , fin_bail, label_actif from ${SCHEMA}.lister_locataires_anciens( $prop_id )" | gum table --columns='NOM, PRENOM, DEBUT BAIL,FIN BAIL,ACTIF' > /dev/null
				
			;;
			4) 
				echo "LISTER CONGÉ ACTIFS :" 
				
				psql -U ${PG_USER} -d $DB --csv -t -c "select * from ${SCHEMA}.lister_demande_conge_active();" | gum table --columns='LOCATION ID,LABEL BIEN,LABEL ACTIF,NOM,PRENOM,DATE FIN DE BAIL,DELAI J' > /dev/null
			;;
			5)
				echo "DEMANDER CONGE :"

				# or ( upper( periode_occupation ) is not null and periode_occupation @> current_date ) order by id
				loc_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat_ws( ' ',  nom, ' ', prenom, ':', id ) from ${SCHEMA}.lister_locataires_presents();" | gum choose --header="Affecter la demande de congé au colcoataire :" --label-delimiter=":" )

				date_fin_bail=''
				
				date_fin_bail=$( gum input --placeholder "Date Fin de Bail Initiale ( YYYY-MM-DD ) ?" )

				while ! verifier_date "${date_fin_bail}"; do
					date_fin_bail=$( gum input --placeholder "Date Fin de Bail Initiale ( YYYY-MM-DD ) ?" )
				done

				if gum spin --show-error --show-stderr --title "Ecriture des modifications en cours ..." -- psql -U ${PG_USER} -d $DB -c "select ${SCHEMA}.enregistrer_demande_conge( ${loc_id}, '${date_fin_bail}' );" 2>&1
				then
					confirm_action "OK : Demande Congé Enregistrée."
				else
					error "KO : Erreur en modifiant les données :" "$er"
				fi
					
			;;
			6)
				echo "ANNULER DEMANDE CONGE"
				echo -e "\t -> Baux en cours, avec congé : exprimé et annulable"
				# on suppose que si la date de fin de bail est supérieure à la date courante, alors la demande de congé est ferme et définitive.
				loc_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat_ws( ' ', label_bien, label_actif, nom, prenom, ':', location_id ) from ${SCHEMA}.lister_demande_conge_active();" | gum choose --header="Quel est le locataire concerné par l'annulation de la demande de congé ?" --label-delimiter=":" )

				if [ $? -eq 0 ] 
				then
					gum confirm "Souhaitez vous poursuivre et valider l'annulation de demande de congé initiale ?"
					if [ $? -eq 1 ] 
					then
						exec "$0"
					else
						if gum spin --show-error --show-stderr --title "Ecriture des modifications en cours ..." -- psql -U ${PG_USER} -d $DB -c "select ${SCHEMA}.annuler_demande_conge( ${loc_id});" 2>&1 
						then
							confirm_action "OK : Demande Congé Annulée."
							
						else
							error "KO : Erreur en modifiant les données :" "$er"
						fi
					fi
				else
					error "KO : Aucun locataire éligible pour annuler une demande de congé."
				fi
					
			exec "$0"

			;;
			7) # "Régulariser les charge:7" 
				echo "REGULARISER LES CHARGES ( par locataire )"
				echo -e "\t -> TODOs ...."
				echo -e "\t -> Créer / Pertinence / Clôturer ...."
					
			;;
			8)
				echo -e "TODO !"
				;;
			9)
				exec "$0"
				;;
		esac

		# to end cases
		exec "$0"
}
