#!/bin/bash

# fichier mis à jour ds la refacto. On ne génère les fichiers que temporairement, lors de l'envoi des quittances. Le contenu des pdfs etant stocké en binaire dans PG ( champ bytea hex encoded )
echo -e "[D] : FUNCTION generer_quittance_io"

psql -U ${PG_USER} -d ${DB} -F'|' -P format=unaligned -tc "${1}" | while IFS='|' read -r id periode fichier nom_fichier; do 
	# quittance_nom_fichier=quittance_loc_id_${loc_id}${nom_prenom}${periode}.pdf

	# bash adds a space from outer space, what's going on ?
	# quittance_nom_fichier=$( echo "${quittance_nom_fichier}" | sed 's/ //g' )

	# echo $quittance_nom_fichier

	full_path="${quittance_dest_repo}/${nom_fichier}" 

	pandoc --wrap=preserve -f markdown -t pdf -o ${full_path} <(echo -e ${fichier} )

	hex_content=$(xxd -p -c 999999999 "${full_path}" | tr -d '\n')
	echo hex_content

	if [ $? -eq 0 ] 
	then

		#psql -U ${PG_USER} -d $DB -v fp="${full_path}" -v id=${id} -c "update ${SCHEMA}.quittance set fichier = pg_read_binary_file( :fp ) where id = :id" 
		psql -U ${PG_USER} -d $DB <<-EOF
			update ${SCHEMA}.quittance set fichier = decode( '${hex_content}', 'hex' ) where id = $id;
		EOF
	
		confirm_action "[ OK ] : ecriture fichier en BDD : ${nom_fichier}" ${er}
	else
		error  "KO : Génération de la quittance ( ${nom_fichier} ) :" "$er"
	fi
done > log.primmo

