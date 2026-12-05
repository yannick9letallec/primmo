# TODO :
# - Ajouter un équipement
# - Réassocier un équipement à un actif
# - Essayer de mapper avec tickets / facture / pdf / notices / garantie ...
#
#"Lister Actifs ( Complétude Inventaire ):12" "Lister par Bien:3" 
equipement(){
	E=$(gum choose --header="Que souhaitez vous faire ?" --label-delimiter=":" "Rechercher:10" "Lister Libres:11" "Lister par catégorie:1" "Lister par Actif:2" "Ajouter Equipement:4" "Supprimer Equipement:5" "Equipement > Dissocier ( rendre disponible ) :6" "Equipement > Associer ( à un autre actif ) :7" "Equipement > Entretient Lister:20" "Retour:9" )

	case $E in
		10) # Rechercher
			txt=''
			while [ -z ${txt} ]; do
				txt=$( gum input --header="Recherche Libre sur les Equipements :" --placeholder="Entrer la recherche à effectuer sur les équipements :" --char-limit="26")
				if ! gum confirm "Réessayer ? "
				then
					exec "$0"
				fi
			done;

			psql -U ${PG_USER} -d $DB -c "select * from ${SCHEMA}.equipement_rechercher( '${txt}' )" | gum table --columns='ID EQUIPEMENT,LABEL,VENDU_PAR,MARQUE,REFERENCE,NUMERO SERIE,NOTE'
			echo $txt


			# if [[ -z ${txt} ]] then
			# 	echo -e "Merci de rentrer une valeur valide"
			# else
			# 	psql -U ${PG_USER} -d $DB --csv -t -c "select ${SCHEMA}.equipement_recherche_libre( '${text}' )" | gum table --print --columns=''

			# 	if [ $? -eq 0 ] 
			# 	then
			# 		confirm_action "[ OK ] Equipement ( ${id_equip} dissocié et déclaré en fin de vie!"
			# 	else
			# 		error "[ KO ] : Equipement ( ${id_equip} non dissocié et non déclaré en fin de vie !"
			# 	fi
			# fi
			exec "$0"
			;;
		11) # Liste des équipements non associés
			res=$( psql -U ${PG_USER} -d $DB --csv -t -c "select categorie, id_equipement, label, marque, reference, numero_serie from ${SCHEMA}.equipement_lister_a_associer()" )
			
			display_or_nil "${res}" "CATEGORIE,ID EQUIPEMENT,LABEL,MARQUE,REFERENCE,NUMERO SERIE" "equipement libre"
				
			exec "$0"
			;;
		12) # Liste des actifs complets / incoplets en terme d'inventaire équipement
			psql -U ${PG_USER} -d $DB --csv -t -c "select categorie, id_equipement, label, marque, reference, numero_serie from ${SCHEMA}.equipement_lister_a_associer()" | gum table  --print --columns='CATEGORIE,ID EQUIPEMENT,LABEL,MARQUE,REFERENCE,NUMERO SERIE'
			exec "$0"
			;;
		1) # equipement par categorie
			id_categorie=$( psql -U ${PG_USER} -d $DB --csv -tc "select ${SCHEMA}.equipement_lister_qte_toutes_categories();" | gum choose --header="Choisissez votre Catégorie :" --label-delimiter=":" )

			res=$( psql -U ${PG_USER} -d $DB --csv -t -c "select * from ${SCHEMA}.equipement_lister_par_categorie( ${id_categorie} )" )

			display_or_nil "${res}" "ID,Label Equipement,Label Actif,Marque,Reference,Nnumero Série,Prix Achat,Date Achat,Date Mise En Service,Entretient Obligatoire" "équipement dans cette catégorie"
			exec "$0"
			;;
		2) # equipement lister par actif
			id_actif=$( psql -U ${PG_USER} -d $DB --csv -tc "select * from ${SCHEMA}.prepa_equipement_lister_par_actif();" | gum choose --header="Choisissez la zone à inventorier :" --label-delimiter=":" )

			res=$( psql -U ${PG_USER} -d $DB --csv -t -c "select * from ${SCHEMA}.equipement_lister_par_actif( ${id_actif} )" )

			display_or_nil "${res}" "Categorie,Equipement,Marque,Reference,Nnumero Seéie,Prix Achat,Date Achat,Date Mise En Service, Entretient Obligatoire" "équipement dans cet actif"

			exec "$0"
			;;
		3)
			echo -e "TODO !"
			exec "$0"
			;;
		4)
			echo -e "TODO !"
			exec "$0"
			;;
		5)
			id_equip=''
			while [ -z "${id_equip}" ] || [ "${#id_equip}" -ne 26 ]; do
				id_equip=$( gum input --header="Equipement à supprimer ( l'équipement sera archivé ) :" --placeholder="Entrer l'ID de l'équipement" --char-limit="26")

				verifier_ulid "${id_equip}"
			done
			
			if  psql -U ${PG_USER} -d $DB --csv -t -c "select ${SCHEMA}.equipement_declarer_fin_de_vie( '${id_equip}' )"; 
			then
				confirm_action "[ OK ] Equipement ( ${id_equip} dissocié et déclaré en fin de vie!"
			else
				error "[ KO ] : Equipement ( ${id_equip} non dissocié et non déclaré en fin de vie !"
			fi

			exec "$0"
			;;
		6)
			id_equip=''

			while [ -z "${id_equip}" ] || [ "${#id_equip}" -ne 26 ]; do
				id_equip=$( gum input --header="Equipement à dissocier ( rendre libre pour un prochain actif par exemple ):" --placeholder="Entrer l'ID de l'équipement" --char-limit="26")

				verifier_ulid "${id_equip}"
			done

			if psql -U ${PG_USER} -d $DB --csv -t -c "select ${SCHEMA}.equipement_dissocier( '${id_equip}' )"; 
			then
				confirm_action "[ OK ] Equipement ( ${id_equip} dissocié !"
			else
				error "[ KO ] : Equipement ( ${id_equip} non dissocié  !"
			fi

			exec "$0"
			;;
		7)
			id_equip=''
			id_actif=''

			while [ -z ${id_equip} ] || [ ${#id_equip} -ne 26 ] || [ -z ${id_actif} ]; do
				id_equip=$( gum input --header="ID Equipement :" --placeholder="Entrer l'ID de l'équipement :" --char-limit="26")
				id_actif=$( gum input --header="ID Actif :" --placeholder="Entrer l'ID de l'actif :" )
				msg=$( gum write --header="ID Actif :" --placeholder="Message :" )

				verifier_ulid "${id_equip}"
				verifier_id_actif "${id_actif}"
			done

			# $quoting madness. But Works with : '#()]}'.     All keyboard chars !
			# $$ $quoting is the solution. Warning : PG specific !
			psql -U ${PG_USER} -d $DB -c "select ${SCHEMA}.equipement_associer_actif( '$id_equip', $id_actif,  trim( \$bimz\$    ${msg}   \$bimz\$ ) )"; 

			# psql -U ${PG_USER} -d $DB << EOF
			# 	PREPARE equip_assoc ( text, int, text ) as  
			# 		select ${SCHEMA}.equipement_associer_actif( \$1, \$2, \$3 );
			# 	EXECUTE equip_assoc( '${id_equip}', ${id_actif}, \$\$${msg}\$\$ );
			# 	DEALLOCATE equip_assoc;	
# EOF

			if [ $? -eq 0 ] 
			then
				confirm_action "[ OK ] Equipement ( ${id_equip} Associé à l'actif ( ${id_actif} ) !"
			else
				error "[ KO ] : Equipement ( ${id_equip} non dissocié à l'actif ( ${id_actif} ) !"
			fi

			exec "$0"
			;;
		20)
			stat=$( psql -U ${PG_USER} -d $DB --csv -t -c "select s || ':' || s as statut from unnest( array_append( enum_range( NULL::${SCHEMA}.entretient_statut )::text[], 'TOUT'  )) s;" | gum choose --header="Quel type d'entretient souhaitez vous consulter ?" --label-delimiter=':' )

				
			# TOUT is a state added by the APP to serve user's need
			res=$( psql -U ${PG_USER} -d $DB --csv -t -c "select * from ${SCHEMA}.entretient_lister( '${stat}' );" )                        

			display_or_nil "${res}" "CIBLE ENTRETIENT, STATUT, LABEL, DATE CREATION, DATE ENTRETIENT, REALISE PAR, EST ENTRETIENT PROFESSIONNEL, NOTE" "entretient dans cette catégorie"

			exec "$0"
			;;
		9)
			exec "$0"
			;;
	esac

	exec "$0"
}

