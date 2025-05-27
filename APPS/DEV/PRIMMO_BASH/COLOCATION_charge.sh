charge () {
		# "Ajouter:2" 
		A=$(gum choose --label-delimiter=":" "Lister:1" )

		case $A in
			1)
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --label-delimiter=":" --header="Choisissez la propriété a affecter :" )
				psql -U ${PG_USER} -d $DB --csv -c "select * from ${SCHEMA}.charges where fk_bien = ${prop_id}" -o tmp_result 

				if [ -s tmp_result ] && [ $( wc -l tmp_result | cut -f1 -d" " ) -gt 1 ];
				then
					cat tmp_result | gum table --no-hide-count > /dev/null
				else 
					gum spin --show-error --show-stderr --title "Aucune charge collective." -- sleep 3
				fi
			;;
			2)
				echo "Ajouter une charge :"

				
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --label-delimiter=":" --header="Choisissez la propriété a affecter :" )

				gum confirm --show-output --affirmative="Collective" --negative="Individuelle" "Choisissez le mode comptable de la charge ?"

				if [ $? -eq 1 ]
				then
					loc_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( nom, ' ', prenom, ':', id ) from ${SCHEMA}.locataire where upper( periode_occupation ) is null or ( upper( periode_occupation ) is not null and periode_occupation @> current_date ) order by id" | gum choose --header="Colocataire à imputer :" --label-delimiter=":" )
					mode_charge=individuel
					type_charge=9999 # charges individuelles
				else
					mode_charge=collectif
					type_charge=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', t.id ) from ${SCHEMA}.type_charge as t join ( select unnest( string_to_array( config -> 'charges_obligatoires', ',' ) )::integer id from primmo_bash_dev.bien b where id = ${prop_id} ) as b on t.id = b.id" | gum choose --header="Choisissez le type de charge collective à ajouter :" --label-delimiter=":")

				fi

				date_emission=$( gum input --placeholder "Date Emission ( YYYY-MM-DD ) ?" )
				periode_debut=$( gum input --placeholder "Période Début ( YYYY-MM-DD ) ?" )
				periode_fin=$( gum input --placeholder "Période Fin ( YYYY-MM-DD ) ?" )
				montant=$( gum input --placeholder "Montant ?" )
				comment=$( gum write --header "Ajouter un commentaire :" )
				file=$( gum file /home/yannickletallec/Téléchargements/IMMO_APP_Bannette )

				echo "Vous aller ajouter une Charge avec les informations suivantes :"
				echo -e "\t Mode Charge : $mode_charge"
				echo -e "\t Type Charge : $type_charge"
				echo -e "\t Date Emission : $date_emission"
				echo -e "\t Période Début : $periode_debut"
				echo -e "\t Période Fin : $periode_fin"
				echo -e "\t Montant : $montant"
				echo -e "\t Commentaire : $comment"

				if [ -z $file ]
				then
					echo -e "\t Fichier : $file"
				else
					echo -e "\t Aucun Fichier Sélectionné ..."
				fi


				gum confirm "Souhaitez vous poursuivre et enregistrer les informations ?"
				
				if [ $? -eq 1 ] 
				then
					: # noop ...
				else
					case $mode_charge in
						collectif)
							sql="INSERT INTO ${SCHEMA}.charges ( fk_type_charge, fk_bien, date_emission, periode, montant, file_name, note ) VALUES ( ${type_charge}, ${prop_id}, '${date_emission}', '[ ${periode_debut}, ${periode_fin} )', ${montant}, '${file}', '${comment}');" 
							;;
						individuel)
							sql="INSERT INTO ${SCHEMA}.charges ( fk_type_charge, fk_locataire, fk_bien, date_emission, montant, file_name, note ) VALUES ( ${type_charge}, ${loc_id}, ${prop_id}, '${date_emission}', ${montant}, '${file}', '${comment}');" 
							;;
					esac

					if [ -z $file ]
					then
						echo -e "\t Copie Fichier : $file"
						er=$( gum spin --show-error --show-stderr --title "Ecriture des données en cours ..." -- cp $file  2>&1 )

						if [ $? -eq 0 ] 
						then
							confirm_action "OK : Fichier Copié."
						else
							error "KO : Erreur en insérant les données :" "$er"
						fi
					fi

					er=$( gum spin --show-error --show-stderr --title "Ecriture des données en cours ..." -- psql -U ${PG_USER} -d $DB -c "${sql}" 2>&1 )

					if [ $? -eq 0 ] 
					then
						confirm_action "OK : Insertion Data."
					else
						error "KO : Erreur en insérant les données :" "$er"
					fi
				fi
			;;
		esac

		exec "$0"
}
