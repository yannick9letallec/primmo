regularisation () {
		A=$(gum choose --label-delimiter=':' "Lister:1" "Estimer:2" "Créer:3" "Retour:5" )

		case $A in
			1)
				# selection des propriétées éligibles aux régularisation ( aka avec des charges collectives )
				res=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat( bien_label, ':', id ) from ${SCHEMA}.bien_lister_avec_charges_collectives_regularisables()" )
				prop_id=$( choose_or_nil "${res}" "Selectionnez la propriété :" "propriété avec charges collectives à réguler" )

				regul_resume=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat_ws( ' ', bien_actif, '(', locataire, ') /', date_regul, ':', id ) from ${SCHEMA}.regularisation_lister( $prop_id )" )
				regul_id=$( choose_or_nil "${regul_resume}" "Sélectionnez une régularisation pour voir le détail :" regularisation )

				regul_detail=$( psql -U ${PG_USER} -d $DB --csv -tc "select id, bien_actif, locataire, date_regul, credit_bailleur, montant_reel_demande, charges_provisionnees_a_date, total_individuel, total_global, est_soldee from ${SCHEMA}.regularisation_lister( $prop_id ) where id = ${regul_id}" )

				display_or_nil "${regul_detail}" "ID,BIEN ACTIF,LOCATAIRE,DATE REGUL,CREDIT BAILLEUR,MONTANT REEL DEMANDE,CHARGES PROVISIONNEES A DATE,TOTAL INDIVIDUEL,TOTAL GLOBAL,EST SOLDEE " regularisation --print


				lignes_regul_detail=$( psql -U ${PG_USER} -d $DB --csv -tc "select * from ${SCHEMA}.location_lire_lignes_regularisations ( ${regul_id} );" )
				display_or_nil "${lignes_regul_detail}" "ID,TYPE CHARGE,TYPE LIGNE REGUL,TOTAL,TOTAL INDIVIDUEL,DATE ARRET,NOTE" "ligne(s) regularisation" "--print"

			;;
			2)
				col_name="Credit bailleur sur provision"
				B=$(gum choose --label-delimiter=':' "Pour un Locataire:1" "Pour un Bien:2" "Pour le patrimoine éligible:3" "Retour:4" )

				case $B in
				1)
					echo "ESTIMATION REGULARISATION POUR LOCATAIRE"

					# selection des propriétées éligibles aux régularisation ( aka avec des charges collectives )
					res=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat( bien_label, ':', id ) from ${SCHEMA}.bien_lister_avec_charges_collectives_regularisables()" )
					prop_id=$( choose_or_nil "${res}" "Selectionnez la propriété :" "propriété avec charges collectives à réguler" )

					res=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat_ws( ' ', nom, prenom, ':', id ) from ${SCHEMA}.lister_locataires_presents( $prop_id )" )
					loc_id=$( choose_or_nil "${res}" "Selectionnez le locataire :" "estimation locataire" )

					regul_estim=$( psql -U ${PG_USER} -d $DB --csv -tc "select * from ${SCHEMA}.regularisation_estimer_encours( id_locataire => $loc_id ) as "${col_name}" " )

					confirm_action "${col_name} = ${regul_estim} €."

					;;
				2)
					echo "ESTIMATION REGULARISATION POUR UN BIEN DONNE"
					# selection des propriétées éligibles aux régularisation ( aka avec des charges collectives )
					res=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat( bien_label, ':', id ) from ${SCHEMA}.bien_lister_avec_charges_collectives_regularisables()" )
					prop_id=$( choose_or_nil "${res}" "Selectionnez la propriété :" "propriété avec charges collectives à réguler" )

					regul_estim=$( psql -U ${PG_USER} -d $DB --csv -tc "select * from ${SCHEMA}.regularisation_estimer_encours( id_bien => $prop_id ) as "${col_name}" " )

					confirm_action "${col_name} = ${regul_estim} €."
					;;

				3)
					echo "TODO"
					;;

				4)
					exec "$0"
					;;

				esac
			;;
			3)
				
			;;
			4)

			;;
			5)
				exec "$0"
			;;
		esac

		exec "$0"
}
