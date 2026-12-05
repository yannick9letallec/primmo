#!/bin/bash
# TODO :
# 	TF
# 	Liasse Document
# 	DDT
# 	Charges Partagées ? Eau ? Elec ?
#
# NOTE: 
# 	x request may have been reported, and played inside a transaction, but they build up on each other ( aka are dependent from each other aka serial execution is required ).
# 	so, there is a link between transaction and sql statement dependency ( kind a repeatable read )
# 	Step may be kept > involving capacity to restart at this point. Or all or nothing scenario.
# 	Choosen pattern is fine, with the default to generate gaps in sequences ( because they are auto incremental ), on error / deletes.  = manual rollback.
# 	SQL / SCHEMA Design speaking : it's another reason to avoid auto incrementing id. ( gap may appear, replication is riskier, id may not be actualized on insert requiring manual update ( alter ... restart ... )
# 	LIP : 1st PG Composite type. personas_small, Derived from the table personas. Allow to share definition between pg sp. BE side, functions needs to be called with ( row( $var1, $var2, $var3 ... n ) ).
# 	Composite types are like table ...without any constraints. For constraint use DOMAINS.
# 	This brings the question, what is the difference between pg object ROW & RECORD.
propriete(){
		P=$(gum choose --header="Que souhaitez vous faire ?" --label-delimiter=":" "Lister Propriétées:1" "Lister Actifs:4" "Réserver Actif:5" "Annuler Réservation Actif:6" "Lister Réservation Actif:7" "Confirmer Réservation Actif:8" "Actif Déclarer Inventaire Complet:9" "Actif Déclarer Inventaire Incomplet:12" "Actif Lister Statut Inventaire:11" "Retour:10" )

		case $P in
			1) # Lister proprietes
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
			4) # Lister les actifs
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
			5) # Ajouter une réservation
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
			6) # Annuler une réservation
				res=$( psql -U ${PG_USER} -d $DB -tc "select concat( denomination_reservataire, ':', id ) from ${SCHEMA}.reservation;" )
				if [[ -z $res ]] 
				then
					nil_data "Aucune réservation en cours ... "
					exec $0
				else

					id_resa=$(  echo $res | gum choose --label-delimiter=':' --header='Selectionnez la réservation à annuler : ' )

					if gum confirm "Confirmer l'annulation de la réservation n° ${id_resa} ?"
					then
						er=$( gum spin --show-error --show-stderr --title "Ecriture des données en cours ..." -- psql -U ${PG_USER} -d $DB -c "delete from $SCHEMA.reservation where id = $id_resa ; " 2>&1 )
	
						if [ $? -eq 0 ] 
						then
							confirm_action "OK : Réservation Supprimée."
						else
							error  "KO : Réservation Non Supprimée." "${er}"
						fi
					else
						exec "$0"
					fi
				fi
				;;
			7) # Lister les réservation
				res=$( psql -U ${PG_USER} -d $DB --csv -tc "select * from ${SCHEMA}.actif_lister_reservation()" ) 
				choose_or_nil "${res}" "PROPRIETE,ACTIF,DENOMINATION_RESERVATAIRE, DATE_CREATION, DATE_PEREMPTION, MONTANT_ARRHES, NOTE" reservation 

				;;
			8) # Confirmer une réservation
				err=0
				res=$( psql -U ${PG_USER} -d $DB -tc "select concat( denomination_reservataire, ':', id ) from ${SCHEMA}.reservation where not est_confirme;" )
				if [[ -z $res ]] 
				then
					nil_data "Aucune réservation en cours ... "
					exec $0
				else
					id_resa=$(  echo $res | gum choose --label-delimiter=':' --header='Selectionnez la réservation à confirmer : ' )
					id_actif=$( psql -U ${PG_USER} -d $DB -Atc "select fk_actif from ${SCHEMA}.reservation where id = $id_resa" )


					# 1.0 Prepa ajout du locataire
					ajouter_personas_form 'locataire'
					# 1.1 Ajout du locataire
	
					IFS=,
					# personas array is expanded with value separated by , ( IFS )
					id_new_personas=$(  psql -U ${PG_USER} -d $DB -Atc "select ${SCHEMA}.personas_ajouter( row( ${personas[*]} ) );" )
					if [[ $? -eq 0 ]]; then
						confirm_action "[ OK ] Nouveau Locataire enregistrée !"
					else
						error "[ KO ] : Erreur lors de l'enregistrement du nouveau locataire."
						err=1
					fi


					# 2.0 Prepa ajout de la location
					ajouter_location_form $id_new_personas $id_actif $id_resa 
					# 2.1 Ajout de la location
					id_new_location=$( psql -U ${PG_USER} -d $DB -Atc "select ${SCHEMA}.location_ajouter( row( ${location[*]} ) );" )
					if [[ $? -eq 0 ]]; then
						confirm_action "[ OK ] Nouvelle Location enregistrée !"
					else
						error "[ KO ] : Erreur lors de l'enregistrement de la nouvelle location."
						err=1
					fi


					# 3 - TIERS
					while gum confirm "Ajouter un tiers à la nouvelle location ?"; do
						# 3.0 - Prepa Ajout tiers liés au bail ?
						ajouter_personas_form 
						# 3.1 - Ajout tiers liés au bail ?
						id_new_location_tiers=$( psql -U ${PG_USER} -d $DB -Atc "select ${SCHEMA}.location_ajouter_tiers( $id_new_location, row( ${personas[*]} ) );" )

						if [[ $? -eq 0 ]]; then
							confirm_action "[ OK ] Tiers enregistré ! ( id tiers : $id_new_tiers ) "
						else
							error "[ KO ] : Erreur lors de l'enregistrement du tiers ( id tiers : $id_new_tiers )."
							err=1
						fi
					done

					psql -U ${PG_USER} -d $DB -Atc "update ${SCHEMA}.reservation set est_confirme = true where id = ${id_resa} ) );"
					if [[ $? -ne 0 ]]; then
						error "[ KO - 1 ] : MAJ du statut de la réservation vers est_coonfirme. Veuillez prévenir le développeur."
					fi	

					# 5 - Confirmation & Report de la gestion des erreurs et du reset 
					if [[ $err -eq 0 ]]; then
						confirm_action "[ OK ] Locataire et location enregistrée !"
					else
						error "[ KO - 1 ] : Une ou des erreurs sont apparues lors de l'enregistrement du locataire et de la location. Veuillez prévenir le développeur."
						error "[ KO - 2 ] : Toutes les données temporaires sont supprimées ( locataire, location, tiers ... )."
						cancel=$( psql -U ${PG_USER} -d $DB -tc "select ${SCHEMA}.actif_annuler_confirmation_reservation( $id_new_personas, $id_new_location );" )

						if [[ $? -eq 0 ]]; then
							confirm_action "[ OK ] Annulation des modification effectuée ( id locataire : $id_new_personas , id location : $id_new_location !"
						else
							error "[ KO ] : Erreur lors de l'annulation des modifications."
						fi

					fi

				fi
				IFS= 
				# TODO : 	sanitisation
				# TODO :	ajouter un garant / une caution 
				# TODO :	enregistrer personas
				# TODO :	enregistrer location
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
