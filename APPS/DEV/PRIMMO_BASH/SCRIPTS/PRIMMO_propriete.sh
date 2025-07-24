#!/bin/bash

# TODO :
# 	TF
# 	Liasse Document
# 	DDT
# 	Charges Partagées ? Eau ? Elec ?
propriete(){
		P=$(gum choose --header="Que souhaitez vous faire ?" --label-delimiter=":" "Lister Propriétées:1" "Lister Actifs:4" "Réserver Actif:5" "Annuler Réservation Actif:6" "Lister Réservation Actif:7" "Confirmer Réservation Actif:8" "Actif Déclarer Inventaire Complet:9" "Actif Déclarer Inventaire Incomplet:12" "Actif Lister Statut Inventaire:11" "Retour:10" )

		case $P in
			1)
				res=$( psql -U ${PG_USER} -d $DB --csv -tc "select label, concat( surface_totale, ' m2' ) as surface, note, config -> 'propriete_adresse' as adresse from ${SCHEMA}.bien" )
				display_or_nil "${res}" "LABEL,SURFACE, NOTE, ADRESSE" propriete
			;;

			2) #TODO : Ajouter ( affiner le modèle ... web app )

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


				
				if gum confirm "Souhaitez vous poursuivre et enregistrer les informations ?"
				then
					er=$( gum spin --show-error --show-stderr --title "Ecriture des données en cours ..." -- psql -U ${PG_USER} -d $DB -c "INSERT INTO ${SCHEMA}.bien ( label, surface_totale, mise_en_service, teom, config, note ) VALUES ( '${label}', '${surface}', '${date_mise_en_service}', '${teom}', hstore( 'charges_collectives_obligatoires', '${charges_arr}' ), '${comment}');" 2>&1 )

					if [ $? -eq 0 ] 
					then
						confirm_action "OK : Insertion Data." "Pensez à ajouter des actifs à votre nouvelle Propriété !"
					else
						error  "KO : Erreur en insérant les données :" "$er"
					fi
				else
					exec "$0"
				fi

			;;
			3) # TODO : "Modifier Les Charges Obligatoires:3" // affiner le modele / 
				# choix de la propriété
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété à impacter :" --label-delimiter=":" )

				charges_oblig=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat(  label, ':', id ) from ${SCHEMA}.type_charge" | gum choose --header="Quelles sont les nouvelles charges obligatoires ?" --no-limit --label-delimiter=":")
				charges_arr=$( echo $charges_oblig | sed 's/ /,/g' )
					
				er=$( gum spin --show-error --show-stderr --title "Enregistrement des modifications en cours ..." -- psql -U ${PG_USER} -d $DB -c "UPDATE ${SCHEMA}.bien set config = '\"charges_collectives_obligatoires\" => \"ARRAY[ $charges_arr ]\" ' where id = $prop_id;" 2>&1 )
				if [ $? -eq 0 ]
				then
					confirm_action "OK : Modification Data."  "Attentionx aux impacts sur les charges et les réguls. Nouveau cas : changement de charges obligatoires en cours de route. ( ex : remplacement chaudière par pompe à chaleur )"
				else
					error  "KO : Erreur en modifiant les données :" "$er"
				fi
			;;
			4)
				echo "Choisissez une propriété :"
				prop_id=$( propriete_choisir )

				actif_lister $prop_id 

				# A=$(gum choose --label-delimiter=':' "Lister:1" "Ajouter:2")
				# case $A in
				# 	1)
				# 		psql -U ${PG_USER} -d $DB --csv -tc "select label, concat( surface, ' m2' ), est_a_assurer, note from ${SCHEMA}.actif where fk_bien = $prop_id" | gum table --columns='LABEL,SURFACE,A ASSURER,NOTE' --widths='30,30,10,200' > /dev/null
				# 	;;
				# 	2)
				# 		echo -e "TODO ..."
				# 		exec "$0"
				# 		label=$( gum input --placeholder "Label ?" )
				# 		surface=$( gum input --placeholder "Surface, en m2 ?" )
				# 		comment=$( gum write --header "Ajouter un commentaire :" )
							
				# 		er=$( gum spin --show-error --show-stderr --title "Ecriture des données en cours ..." -- psql -U ${PG_USER} -d $DB -c "INSERT INTO ${SCHEMA}.actif ( label, fk_bien, surface, note ) VALUES ( '${label}', '${prop_id}', '${surface}', '${comment}');" 2>&1 )

				# 		if [ $? -eq 0 ]
				# 		then
				# 			confirm_action "OK : Insertion Data."
				# 		else
				# 			error "KO : Erreur en insérant les données :" "$er"
				# 		fi
				# 	;;
				# esac
			;;
			5)
				# Ajouter une réservation
				prop_id=$( psql -U ${PG_USER} -d $DB --csv -t -c "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété :" --label-delimiter=":" )

				actif_id=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat( label, ':', id ) from ${SCHEMA}.actif where fk_bien = $prop_id" | gum choose --label-delimiter=':' --header="Choisissez l'actif à réeerver :" )
				denomination=$( gum input --placeholder='Information sur le locataire ( Nom, Prenom, age )' )
				note=$( gum input --placeholder='Information supplémentaires ...( Caution, situation, point de vigilance )' )
				

				if gum confirm "Confirmer l'ajout de la réservation sur l'actif ${actif_id} ?"
				then
					psql -U ${PG_USER} -d $DB --csv -tc "select ${SCHEMA}.actif_ajouter_reservation( ${actif_id}, denomination_reservataire => '${denomination}', note => '${note}' )"

					if [ $? -eq 0 ]
					then
						confirm_action "OK : Réservation Ajoutée."
					else
						error  "KO : Réservation : Ajout impossible." "$er"
					fi
					
					exec "$0"
				else
					exec "$0"
				fi
				;;
			6)
				# Annuler une réservation
				id_resa=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat( denomination_reservataire, ':', id ) from ${SCHEMA}.reservation" | gum choose --label-delimiter=':' --header='Choisissez la résevation à annuler :' )
				
				if gum confirm "Confirmer l'annulation de la réservation n° ${id_resa} ?"
				then
					er=$( gum spin --show-error --show-stderr --title "Ecriture des données en cours ..." -- psql -U ${PG_USER} -d $DB -c "delete from ${SCHEMA}.reservation where id = ${id_resa};" 2>&1 )

					if [ $? -eq 0 ] 
					then
						confirm_action "OK : Réservation Supprimée."
					else
						error  "KO : Réservation Non Supprimée." "${er}"
					fi
				else
					exec "$0"
				fi

				;;
			7)
				# Lister les réservation
				res=$( psql -U ${PG_USER} -d $DB --csv -tc "select * from ${SCHEMA}.actif_lister_reservation()" ) 
				display_or_nil "${res}" "PROPRIETE,ACTIF,DENOMINATION_RESERVATAIRE, DATE_CREATION, DATE_PEREMPTION, MONTANT_ARRHES, NOTE" reservation

				;;
			8) # Confirmer une réservation
				;;
			9) # Declarer inventaire complet 
				echo "Choisissez une propriété :"
				prop_id=$( lister_propriete )

				echo "Choisissez un actif : $prop_id"
				id_actif=$( choisir_actif_pour_statut_inventaire $prop_id "false" )

				lab=$( psql -U ${PG_USER} -d $DB --csv -tc "select ${SCHEMA}.actif_declarer_inventaire_complet( ${id_actif} )" )
				if [ $? -eq 0 ] 
				then
					confirm_action "OK : Inventaire complet pour l'actif : ${lab}."
				else
					error "OK : Inventaire complet pour l'actif : ${lab}."
				fi


				exec "$0"
				;;
			12) # Declarer inventaire incomplet 
				echo "Choisissez une propriété :"
				prop_id=$( lister_propriete )

				echo "Choisissez un actif : $prop_id"
				id_actif=$( choisir_actif_pour_statut_inventaire $prop_id "true" )

				lab=$( psql -U ${PG_USER} -d $DB --csv -tc "select ${SCHEMA}.actif_declarer_inventaire_incomplet( ${id_actif} )" )
				if [ $? -eq 0 ] 
				then
					confirm_action "OK : Inventaire complet pour l'actif : ${lab}."
				else
					error "OK : Inventaire complet pour l'actif : ${lab}."
				fi


				exec "$0"
				;;
			11) # actif lister statut inventaire
				echo "Choisissez une propriété :"
				prop_id=$( propriete_choisir )

				res=$( psql -U ${PG_USER} -d $DB --csv -tc "select * from ${SCHEMA}.actif_lister_statut_inventaire( ${prop_id} )" ) 

				display_or_nil "${res}" "LABEL ACTIF, STATUT INVENTAIRE" inventaire
				exec "$0"
				;;
			10)
				exec "$0"
				;;
		esac

		# to end cases
		exec "$0"
}
