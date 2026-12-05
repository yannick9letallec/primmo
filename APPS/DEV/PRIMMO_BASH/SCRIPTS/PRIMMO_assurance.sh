assurance () {
		# 2 types de pb :
		#	 Absence d'attestation
			# Renouvellement à venir / MAJ
			# Mauvaise adresse / Incomplète
			#
		export email_subject="[IMPORTANT] : Rappel Attestation Assurance Habitation"

		A=$(gum choose --label-delimiter=':' "Situation par Locataires Actif:1" "Situation par Locataires Anciens ?:2" "Relancer:3" "Retour:4" )

		case $A in
			1)
				# | gum choose --header="Rappel attestation d'Assurance :" --label-delimiter=":" )
				# 1 - affichage des infos
				# where_clause="upper( l.periode_occupation ) is null or current_date < upper( l.periode_occupation )"
				psql -U ${PG_USER} -d $DB --csv -t -c "select concat_ws( ' ', denomination, nom, prenom ), concat( E'\t\t', statut ), statut_relance, type_relance, info_location from ${SCHEMA}.assurance_habitation_situation()" | gum table  --print --columns='LOCATAIRE,STATUT,RELANCE STATUT,TYPE RELANCE,INFO LOCATAIRE'
				nb_relances=$( psql -U ${PG_USER} -d $DB --csv -t -c "select count( statut ) from ${SCHEMA}.assurance_habitation_situation() where statut ~ 'KO';" )
				nb_loc_presents=$( psql -U ${PG_USER} -d $DB -t --csv -c "select ${SCHEMA}.nb_locataires_present();" )


				echo "${nb_relances} / ${nb_loc_presents} locataires à relancer." 
				exec "$0"

				;;
			2)
				gum spin --show-error --show-stderr --title "... TODO ...( Dans un but d'analyse : nombre de défaults, typologie ( D/P/A), périodes non couvertes ...) " -- sleep 3
				;;
			3) # relancer la demande d'attestation d'assurance
				export loc_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( nom, ' | ', statut, ' | ', statut_relance, ' | ', type_relance, ':', loc_id ) from ${SCHEMA}.assurance_habitation_situation() where statut ~ 'KO'" ) 

				loc_id=$( choose_or_nil "${loc_id}" "Rappel attestation d'Assurance :" "relance(s) necessaire(s) trouvé(s)" --no-limit )
				echo ">>> ${loc_id} <<<"


				if [[ $? -eq 0 ]] 
				then
					if gum spin --show-error --show-stderr --title "[ En Cours ] Envoi email, Relance Attestation Assurance " -- bash -c './PRIMMO_envoyer_email_relance_attestation_assurance.sh 2>&1' 
					then
						confirm_action "[ OK ] Relance Attestation Assurance envoyée !"
					else
						error "[ KO ] : Erreur Relance Attestation Assurance. "
					fi
				else
					echo -e 'Aucun locataire / location selectionné pour la relance. Sortie.'
					exec "${0}"
				fi


				# 1 - affihcher le statut des relances.
				# 2 - gum multiple, choisir les locataires à relancer
				exec "$0"
				;;

			4)
				exec "$0"
		esac
}
