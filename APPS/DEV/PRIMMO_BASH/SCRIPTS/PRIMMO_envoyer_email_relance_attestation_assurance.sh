#!/bin/bash -uex

echo "------------------------"
echo "------------------------"
echo "------------------------"
echo "------------------------"
echo ${loc_id}
for id in ${loc_id}; do
	
	if psql -U ${PG_USER} -d ${DB} --csv -t -c "call ${SCHEMA}.assurance_habitation_generer_relance( ${id} )"
	then
		confirm_action "[ OK ] : Relance Attestation Assurance envoyée !"
	else
		error "[ KO ] : Erreur Relance Attestation Assurance. "
	fi

	if [[ $ENV = 'prod' ]]; then
		email_dest=$( psql -U ${PG_USER} -d ${DB} --csv -t -c "select email from ${SCHEMA}.locataire where id = ${id};" )
	else
		# les emails destinataires doivent etre séparés par des espaces. D'ou l'bsence de guillements dans le passage de la variable à Mutt.
		email_dest="${email_test_0}"
	fi

	echo -e "DESTINATAIRE(S) EMAIL : ${email_dest}"

	msg=$( psql -U ${PG_USER} -d ${DB} -P format=unaligned -t -c "select email_corps from ${SCHEMA}.assurance_resp_civ_relance where fk_location = ${id} order by id desc limit 1" | pandoc -f markdown -t html )
	mutt -d 5 -e "set content_type=text/html" -s "${email_subject}" < <( echo "${msg}" ) -- "${email_dest}"
done

