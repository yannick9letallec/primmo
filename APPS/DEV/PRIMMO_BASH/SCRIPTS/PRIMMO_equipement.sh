# TODO :
# - Ajouter un équipement
# - Réassocier un équipement à un actif
# - Essayer de mapper avec tickets / facture / pdf / notices / garantie ...
equipement(){
	E=$(gum choose --header="Que souhaitez vous faire ?" --label-delimiter=":" "Lister par catégorie:1" "Lister par Actif:2" "Lister par Bien:3" "Ajouter Equipement:4" "Supprimer Equipement:5" "Equipement > Dissocier ( rendre disponible ) :6" "Equipement > Associer ( à un autre actif ) :7" "Equipement > Entretient A venir:7" "Equipement > Entretient Historique:8" "Retour:9" )

	case $E in
		1)
			id_categorie=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat_ws( ' ', c.label, '(', count( e.id_equipement ), ')', ':', c.id_categorie ) from ${SCHEMA}.categories_equipement c inner join ${SCHEMA}.equipement e on e.fk_categorie_equipement = c.id_categorie group by c.id_categorie;" | gum choose --header="Choisissez votre Catégorie :" --label-delimiter=":" )

			psql -U ${PG_USER} -d $DB --csv -t -c "select * from ${SCHEMA}.equipement_lister_par_categorie( ${id_categorie} )" | gum table  --print --columns='ID,Actif,Equipement,Marque,Reference,Nnumero Série,Prix Achat,Date Achat,Date Mise En Service,Entretient Obligatoire'
			exec "$0"
			;;
		2)
			id_actif=$( psql -U ${PG_USER} -d $DB --csv -tc "select concat_ws( ' ', b.label, '>', a.label, '(', count( a.id ), ')', ':', a.id ) from ${SCHEMA}.actif a inner join ${SCHEMA}.bien b on a.fk_bien = b.id inner join ${SCHEMA}.association_equipement ass on ass.fk_id_actif = a.id group by b.label, a.id order by b.label, a.label" | gum choose --header="Choisissez la zone à inventorier :" --label-delimiter=":" )

			psql -U ${PG_USER} -d $DB --csv -t -c "select * from ${SCHEMA}.equipement_lister_par_actif( ${id_actif} )" | gum table  --print --columns='Categorie,Equipement,Marque,Reference,Nnumero Seéie,Prix Achat,Date Achat,Date Mise En Service, Entretient Obligatoire'

			exec "$0"
			;;
		3)
			echo -e "TODO ..."
			exec "$0"
			;;
		4)
			echo -e "TODO ..."
			exec "$0"
			;;
		5)
			id_equip=$( gum input --header="ID Equipement :" --placeholder="Entrer l'ID de l'équipement" --char-limit="26")
			if [[ -z ${id_equip} || ${#id_equip} -ne 26 ]] then
				echo -e "Merci de rentrer une valeur valide"
			else
				psql -U ${PG_USER} -d $DB --csv -t -c "select ${SCHEMA}.equipement_declarer_fin_de_vie( '${id_equip}' )"; 

				if [ $? -eq 0 ] 
				then
					confirm_action "[ OK ] Equipement ( ${id_equip} dissocié et déclaré en fin de vie!"
				else
					error "[ KO ] : Equipement ( ${id_equip} non dissocié et non déclaré en fin de vie !"
				fi
			fi
			# exec "$0"
			;;
		6)
			echo -e "DISSOCIER ( rendre libre ) un équipement."
			id_equip=$( gum input --header="ID Equipement :" --placeholder="Entrer l'ID de l'équipement" --char-limit="26")
			if [[ -z ${id_equip} || ${#id_equip} -ne 26 ]] then
				echo -e "Merci de rentrer une valeur valide"
			else
				psql -U ${PG_USER} -d $DB --csv -t -c "select ${SCHEMA}.equipement_dissocier( '${id_equip}' )"; 

				if [ $? -eq 0 ] 
				then
					confirm_action "[ OK ] Equipement ( ${id_equip} dissocié !"
				else
					error "[ KO ] : Equipement ( ${id_equip} non dissocié  !"
				fi
			fi
			# exec "$0"
			exec "$0"
			;;
		7)
			echo -e "REASSOCIER un équipement ( à un actif )."
			id_equip=$( gum input --header="ID Equipement :" --placeholder="Entrer l'ID de l'équipement :" --char-limit="26")
			id_actif=$( gum input --header="ID Actif :" --placeholder="Entrer l'ID de l'actif :" )
			msg=$( gum write --header="ID Actif :" --placeholder="Message :" )

			if [[ -z ${id_equip} || ${#id_equip} -ne 26 || -z ${id_actif} ]] then
				echo -e "Merci de rentrer une valeur valide"
			else
				# psql -U ${PG_USER} -d $DB -v id_equip="'$id_equip'" -v id_actif=$id_actif -v msg="'$msg'" -c "select ${SCHEMA}.equipement_associer_actif( :id_equip, :id_actif, :msg  )"; 

				psql -U ${PG_USER} -d $DB << EOF
					PREPARE equip_assoc ( text, int, text ) as  
						select ${SCHEMA}.equipement_associer_actif( \$1, \$2, \$3 );
					EXECUTE equip_assoc( '${id_equip}', ${id_actif}, \$\$${msg}\$\$ );
					DEALLOCATE equip_assoc;	
EOF


				if [ $? -eq 0 ] 
				then
					confirm_action "[ OK ] Equipement ( ${id_equip} Associé à l'actif ( ${id_actif} ) !"
				else
					error "[ KO ] : Equipement ( ${id_equip} non dissocié à l'actif ( ${id_actif} ) !"
				fi
			fi
			exec "$0"
			;;
		8)
			exec "$0"
			;;
		9)
			exec "$0"
			;;
	esac

	exec "$0"
}

