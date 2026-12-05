#!/bin/bash

# fichier mis à jour ds la refacto. Le contenu des pdfs est stocké en binaire dans PG ( champ bytea hex encoded ), et archivé ( plus rapide si besoin de réenvoi, et pas de besoin de maj ). 
# On considère une quittance éditée comme pérenne.
echo -e "[ INFO ] : FUNCTION generer_quittance"

psql -U ${PG_USER} -d ${DB} -F'|' -P format=unaligned -tc "${1}" | while IFS='|' read -r id periode fichier nom_fichier; do 
	# bash adds a space from outer space, what's going on ?
	full_path="${quittance_dest_repo}/${nom_fichier}" 

	if [ ! -f "${full_path}" ]
	then
		pandoc --wrap=preserve -f markdown -t pdf -o ${full_path} <( echo -e ${fichier} )
	fi

	hex_content=$(xxd -p -c 999999999 "${full_path}" | tr -d '\n')
	echo hex_content

	if [ $? -eq 0 ] 
	then
		# hard to tranfer variables from bash to psql ( --set / -v ) so from -c to EOF style
		# psql -U ${PG_USER} -d $DB -v fp="${full_path}" -v id=${id} -c "update ${SCHEMA}.quittance set fichier = pg_read_binary_file( :fp ) where id = :id" 
		# heredoc style permet une interpolation des variables dans la xhaine avant le transfert a PG
		psql -U ${PG_USER} -d $DB <<-EOF
			update ${SCHEMA}.quittance set fichier = decode( '${hex_content}', 'hex' ) where id = $id;
		EOF
	
		confirm_action "[ OK ] : ecriture fichier en BDD : ${nom_fichier}" ${er}
	else
		error  "KO : Génération de la quittance ( ${nom_fichier} ) :" "$er"
	fi
done > log.primmo
