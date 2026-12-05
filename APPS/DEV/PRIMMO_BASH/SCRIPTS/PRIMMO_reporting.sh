reporting () {
		echo "- SECTION REPORTING - PROJECT :: Mini/CLI - Dashboard "
		A=$(gum choose --label-delimiter=":" "Colocataires:1" "Charges:2" "Propriétées:3" "Régularisations:4" )
		case $A in 
			1) # colocataires
				echo "TODO ..."
				exec "$0"
			;;
			2) # charges recuperables
				prop_id=$( lister_propriete )

				# MSG : charges saisies sont à jour ?
				charges_a_jour=$( psql -U ${PG_USER} -d $DB --csv -tc "select * from ${SCHEMA}.charges_verifier_factures_sont_saisies( ${prop_id} );" )
				if [[  "$charges_a_jour" = "t" ]]; then
					msg="La saisie des factures est à jour"
				elif [[ "$charges_a_jour" = 'f' ]]; then
					msg="La saisie des factures est en retard."
				else
					msg="La propriété sélectionnée n'a pas de charges récupérables connues. Intégrer la TEOM ?"
				fi
				
				confirm_action "$msg"

				B=$(gum choose --label-delimiter=":" "Historique:1" )
				case $B in
					1)
						data=$( psql -U ${PG_USER} -d $DB --csv -t <<-SQL
							select * from ${SCHEMA}.charge_reporting_point_de_situation( ${prop_id} )
							SQL
						)
							# \crosstabview  - "Label", "Année", "Montant" 
						
						display_or_nil "$data" "Année,Montant,Label" "Historique Charges" "--print -w 100,100,100"

						exec "$0"
						;;
					2)
						;;
				esac

			;;
			3) # proprietes
				echo "TODO ..."
				exec "$0"
			;;
			4) # Regularisations
				B=$(gum choose --label-delimiter=":" "Historique:2" "Encours:1" )
				case $B in
					1) # Historique
						echo "TODO ..."
						exec "$0"
						;;
					2) # Encours
						echo "TODO ..."
						exec "$0"
						;;
				esac
			;;
		esac
}
