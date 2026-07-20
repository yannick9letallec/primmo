#!/bin/bash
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
	export quittance_dest_repo="/tmp"
	# export quittance_dest_repo="./Files/QUITTANCES"

	# A=$(gum choose --label-delimiter=":" "EDITER:1" "Lister Présents:2" "Lister Anciens:3" "Lister Congés:4" "Demander Congé:5" "Annuler Demande Congé:6" "Retour:8" )

	export location_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select * from ${SCHEMA}.quittance_statut_from_gum()" | gum choose --header="Choisir le locataire pour lequel générer la/les quittances :" --label-delimiter=":" )
	location_id="${location_id// /}"

	if [ -z $location_id ]
	then
		gum style --foreground 212 --border-foreground 212 --border double --align center --width 50 --margin "1 2" --padding "2 4" "ARRET : Aucun locataire sélectionné"
		exec "$0"
	else
		er=$( gum spin --show-error --show-stderr --title "Mise à jour des quittances en cours" -- psql -U ${PG_USER} -d $DB -c "select ${SCHEMA}.quittance_generer( ${location_id} );" 2>&1 )
		if [ $? -eq 0 ] 
		then
			confirm_action "OK : Formattage & Enregistrement en BDD des Quittances ( format : .md )." ${er}

			# selection des quittances 
			ids=""
			for id in ${id_quittances_a_envoyer}; do
				ids+="'${id}',"
			done

			id_quittances_a_envoyer=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( periode_couverte, ':', id ) from ${SCHEMA}.quittance where fk_location=${location_id} order by id" | gum choose --header="Envoyer des quittances par mail ?" --no-limit --label-delimiter=":" --output-delimiter=" " )

			# preparation des fichiers binaires stockés en base ( bytea )
			sql="copy ( select id || '|' || periode_couverte || '|' || contenu || '|' || nom_fichier from ${SCHEMA}.quittance where fk_location = ${location_id} and fichier is null ) to stdout;"
			gum spin --show-error --show-stderr --title "Génération des fichiers de quittance en cours ( ! EN BDD )..." -- ./PRIMMO_generer_fichier_quittance.sh "${sql}"

			# ! EMAIL DESTINATAIRE SELECTION
			if [ ${ENV} = 'prod' ]
			then
				email_dest=$( psql -U ${PG_USER} -d ${DB} -tc "select email from ${SCHEMA}.personas p inner join ${SCHEMA}.location l on l.fk_personas = p.id where l.id = ${location_id};" )
				email_dest="${email_dest} ${email_admin}"
			else
				email_dest=${email_admin} 
			fi

			echo -e "DESTINATAIRE(S) EMAIL : ${email_dest}"
			echo ${quittance_dest_repo}
					
			if gum confirm "Envoyer les quittances par email ?"
			then
				# copy bin content to file system
				file_name=""
				file_names=""
				for id in ${id_quittances_a_envoyer}; do
					echo "ID Quittance : ${id}"
					file_name=$(psql -U ${PG_USER} -d ${DB} -Atc "select concat( '${quittance_dest_repo}', '/', nom_fichier ) from ${SCHEMA}.quittance where id = ${id};")

					# ! copy from postgre generates pg ownership
					# psql -U ${PG_USER} -d ${DB} <<-EOF
					psql -U ${PG_USER} -d ${DB} -c "select encode( fichier, 'hex' ) from ${SCHEMA}.quittance where id = ${id}"  | xxd -r -p > "${file_name}"
					file_names+="${file_name} "
				done

				# quittances_pj=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( '${quittance_dest_repo}', '/', nom_fichier ) from ${SCHEMA}.quittance where id in ( "${ids::-1}" )" ) 

				# Hot Oneliner. mutt is handled by 'gum spin'. Attached files are by procee substitution, with content directly delivered from PG. Wich hack how mutt awaits for attachments. Finally, recipients are added ( after the last -- ).
				# One could use cc / CC ...

				if gum spin --show-error --show-stderr --title "Envoi email en cours ( ${ids} quittances attachées )." -- mutt -s "${email_subject}" -a ${file_names} < <( psql -U ${PG_USER} -d ${DB} -tc "copy ( select config ->> 'quittance_email_tpl' from ${SCHEMA}.bien b inner join ${SCHEMA}.actif a on b.id = a.fk_bien inner join ${SCHEMA}.location l on a.id = l.fk_actif where l.id = ${location_id} ) to stdout;" | sed -e 's/\\n/\n/g' ) -- ${email_dest} 
				then
					confirm_action "OK : Envoi email : " ${er}

					for f in ${file_names}; do
						rm -f ${f}
						#psql -U ${PG_USER} -d ${DB} <<-EOF
						#	copy ( select '' ) to PROGRAM 'rm -f ${f}';
						#EOF
					done

				else
					error  "KO : Envoi email :" "$er"
				fi
			else
				exec "$0"
			fi
			# error  "KO : Erreur en générant les quittances :" "$er"
		else
			exec "$0"
		fi
	fi

	exec "$0"
}
