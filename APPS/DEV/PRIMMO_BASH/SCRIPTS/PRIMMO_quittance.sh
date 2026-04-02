# USE CASES :
# 	Cas 0 : Aucune quittance générée / éditée
# 	Cas : 1 DEs Quittances Existent
# 		1.1 : Mise à jour nécessaire
# 		1.2 : A jour
# 	Dans tous les cas, on souhaite pouvoir réenvoyer les quittances par email

# TODO :
	# Decomposer le pipeline actuel, en sous tâches à la main du user
	# EDITER EN BASE / CREER FICHIER / ENVOI EMAIL
quittance () {
	email_subject="Vos Quittances de Loyer."


	echo "- SECTION QUITTANCES -"
	export quittance_dest_repo="./Files/QUITTANCES"

	# A=$(gum choose --label-delimiter=":" "EDITER:1" "Lister Présents:2" "Lister Anciens:3" "Lister Congés:4" "Demander Congé:5" "Annuler Demande Congé:6" "Retour:8" )

	export location_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select * from ${SCHEMA}.quittance_statut_from_gum()" | gum choose --header="Choisir le locataire pour lequel générer la/les quittances :" --label-delimiter=":" )
	location_id="${location_id// /}"

	if [ -z $location_id ]
	then
		gum style --foreground 212 --border-foreground 212 \
			--border double --align center --width 50 \
			--margin "1 2" --padding "2 4" \
			"ARRET : Aucun locataire sélectionné"
		exec "$0"
	else
		if gum confirm "Poursuivre et générer les quittances ?"
		then
			er=$( gum spin --show-error --show-stderr --title "Génération des quittances en cours" -- psql -U ${PG_USER} -d $DB -c "select ${SCHEMA}.quittance_generer( ${location_id} );" 2>&1 )
			if [ $? -eq 0 ] 
			then
				confirm_action "OK : Formattage & Enregistrement en BDD des Quittances ( format : .md )." ${er}

				if gum confirm "Générer les fichiers liés aux quittances ?"
				then
					# 0 - recherche de quittance préexistante 
					quittance_listing=$( find ${quittance_dest_repo} -name "quittance_loc_id_${location_id}*" -type f -printf '%f\n' ) 
					nb_quittance=$( find ${quittance_dest_repo} -name "quittance_loc_id_${location_id}*" -type f -printf '%f\n' | wc -l )

					sql="copy ( select id || '|' || periode_couverte || '|' || contenu || '|' || nom_fichier from ${SCHEMA}.quittance where fk_location = ${location_id}  " 

					if [[ $nb_quittance -eq  0 ]]
					then
						echo 'AUCUN FICHIER DE QUITTANCE TROUVE'
						sql="${sql} ) to stdout"
					else
						quittance_derniere=$( echo -e "${quittance_listing}" | sort -r | head -1 | grep -oP '\d{4}-\d{2}' )

						echo -e ""${nb_quittance}" FICHIER(S) DE QUITTANCE(S) TROUVEE(S). Dernier en date : "${quittance_derniere}""
						sql="${sql} and periode_couverte > "\'${quittance_derniere}\'" ) to stdout"
					fi

					 gum spin --show-error --show-stderr --title "Génération des fichiers de quittance en cours ..." -- ./PRIMMO_generer_fichier_quittance.sh "${sql}"

					# gestion des quittances à jour, on selectionne celles à envoyer par email.
					id_quittances_a_envoyer=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( periode_couverte, ':', id ) from ${SCHEMA}.quittance where fk_location=${location_id}" | gum choose --header="Envoyer des quittances par mail ?" --no-limit --label-delimiter=":" --output-delimiter=" " )

					ids=""
					for id in ${id_quittances_a_envoyer}; do
						ids+="'${id}',"
					done

					# ! EMAIL DESTINATAIRE SELECTION
					if [ ${ENV} = 'prod' ]
					then
						email_dest=$( psql -U ${PG_USER} -d ${DB} -tc "select email from ${SCHEMA}.personas p inner join ${SCHEMA}.location l on l.fk_personas = p.id where l.id = ${location_id};" )
						email_dest="${email_dest} ${email_test_0}"
					else
						email_dest=${email_test_0} 
					fi

					echo -e "DESTINATAIRE(S) EMAIL : ${email_dest}"
					
					if gum confirm "Envoyer les quittances par email ?"
					then
						quittances_pj=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( '${quittance_dest_repo}', '/', nom_fichier ) from ${SCHEMA}.quittance where id in ( "${ids::-1}" )" ) 
						# quittances_pj=$( psql -U ${PG_USER} -d $DB --csv -t -c "select fichier from ${SCHEMA}.quittance where id in ( "${ids::-1}" )" ) 

						# Hot Oneliner. mutt is handled by 'gum spin'. Attached files are by procee substitution, with content directly delivered from PG. Wich hack how mutt awaits for attachments. Finally, recipients are added ( after the last -- ).
						# One could use cc / CC ...
						if gum spin --show-error --show-stderr --title "Envoi email en cours ( ${ids} quittances attachées )." -- mutt -s "${email_subject}" -a ${quittances_pj} < <( psql -U ${PG_USER} -d ${DB} -tc "copy ( select config ->> 'quittance_email_tpl' from ${SCHEMA}.bien b inner join ${SCHEMA}.actif a on b.id = a.fk_bien inner join ${SCHEMA}.location l on a.id = l.fk_actif where l.id = ${location_id} ) to stdout;" | sed -e 's/\\n/\n/g' ) -- ${email_dest} 
						then
							confirm_action "OK : Envoi email : " ${er}
						else
							error  "KO : Envoi email :" "$er"
						fi
					else
						exec "$0"
					fi
				else
					exec "$0"
				fi
			else
				error  "KO : Erreur en générant les quittances :" "$er"
			fi
		else
			exec "$0"
		fi
	fi

	exec "$0"
}
