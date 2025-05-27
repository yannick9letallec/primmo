propriete(){
		A=$(gum choose --header="Que souhaitez vous faire ?" --label-delimiter=":" "Lister:1" "Lister Actifs:4" "Retour:5" )

		case $A in
			1)
				psql -U ${PG_USER} -d $DB --csv -c "select label, concat( surface_totale, ' m2' ) as surface, note from ${SCHEMA}.bien" | gum table > /dev/null
			;;
			2) # Ajouter ( affiner le modèle ... web app )

				label=$( gum input --placeholder "Label ?" )
				surface=$( gum input --placeholder "Surface Totale, en m2 ?" )
				date_mise_en_service=$( gum input --placeholder "Date mise en service ( YYYY-MM-DD ) ?" )
				teom=$( gum input --placeholder "TEOM ?" )
				comment=$( gum write --header "Ajouter un commentaire :" )

				charges_oblig=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat(  label, ':', id ) from ${SCHEMA}.type_charge" | gum choose --header="Quelles sont les charges collectives obligatoires ?" --no-limit --label-delimiter=":")
				charges_arr=$( echo $charges_oblig | sed 's/ /,/g' )

				# echo $label $surface $date_mise_en_service $teom $comment $charges_oblig
				echo "Vous aller ajouter une Propriété avec les informations suivantes :"
				echo -e "\t Label : $label"
				echo -e "\t Surface : $surface"
				echo -e "\t Date mise en service : $date_mise_en_service"
				echo -e "\t TEOM : $teom"
				echo -e "\t Commentaire : $comment"
				echo -e "\t Charges Obligatoires : $charges_arr"


				gum confirm "Souhaitez vous poursuivre et enregistrer les informations ?"
				if [ $? -eq 1 ] 
				then
					: # noop
				else
					er=$( gum spin --show-error --show-stderr --title "Ecriture des données en cours ..." -- psql -U ${PG_USER} -d $DB -c "INSERT INTO ${SCHEMA}.bien ( label, surface_totale, mise_en_service, teom, config, note ) VALUES ( '${label}', '${surface}', '${date_mise_en_service}', '${teom}', hstore( 'charges_obligatoires', '${charges_arr}' ), '${comment}');" 2>&1 )

					if [ $? -eq 0 ] 
					then
						confirm_action "OK : Insertion Data." "Pensez à ajouter des actifs à votre nouvelle Propriété !"
					else
						error  "KO : Erreur en insérant les données :" "$er"
					fi

				fi

			;;
			3) # "Modifier Les Charges Obligatoires:3" // affiner le modele / 
				# choix de la propriété
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété à impacter :" --label-delimiter=":" )

				charges_oblig=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat(  label, ':', id ) from ${SCHEMA}.type_charge" | gum choose --header="Quelles sont les nouvelles charges obligatoires ?" --no-limit --label-delimiter=":")
				charges_arr=$( echo $charges_oblig | sed 's/ /,/g' )
					
				er=$( gum spin --show-error --show-stderr --title "Enregistrement des modifications en cours ..." -- psql -U ${PG_USER} -d $DB -c "UPDATE ${SCHEMA}.bien set config = '\"charges_obligatoires\" => \"ARRAY[ $charges_arr ]\" ' where id = $prop_id;" 2>&1 )
				if [ $? -eq 0 ]
				then
						confirm_action "OK : Modification Data."  "Attentionx aux impacts sur les charges et les réguls. Nouveau cas : changement de charges obligatoires en cours de route. ( ex : remplacement chaudière par pompe à chaleur )"
				else
					error  "KO : Erreur en modifiant les données :" "$er"
				fi
			;;
			4)
				echo "Choisissez une propriété :"
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété :" --label-delimiter=":" )


				psql -U ${PG_USER} -d $DB --csv -c "select * from ${SCHEMA}.actif where fk_bien = $prop_id" | gum table > /dev/null

				# A=$(gum choose "Lister" "Ajouter")
				case $A in
					Lister)
						psql -U ${PG_USER} -d $DB --csv -c "select * from ${SCHEMA}.actif where fk_bien = $prop_id" | gum table
					;;
					Ajouter)
						label=$( gum input --placeholder "Label ?" )
						surface=$( gum input --placeholder "Surface, en m2 ?" )
						comment=$( gum write --header "Ajouter un commentaire :" )
							
						er=$( gum spin --show-error --show-stderr --title "Ecriture des données en cours ..." -- psql -U ${PG_USER} -d $DB -c "INSERT INTO ${SCHEMA}.actif ( label, fk_bien, surface, note ) VALUES ( '${label}', '${prop_id}', '${surface}', '${comment}');" 2>&1 )

						if [ $? -eq 0 ]
						then
							confirm_action "OK : Insertion Data."
						else
							error "KO : Erreur en insérant les données :" "$er"
						fi
					;;
				esac
			;;
			5)
				exec "$0"
				;;
		esac

		# to end cases
		exec "$0"
}
