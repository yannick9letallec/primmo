#!/bin/bash


if [[ $ENV = 'prod' ]]; then
	echo -e "ENVIRONNEMENT : PRODUCTION"
elif [[ $ENV = 're7' ]]; then
	echo -e "ENVIRONNEMENT : RE7"
	trap ‘echo DEBUG $LINENO‘ DEBUG
elif [[ $ENV = 'dev' ]]; then
	echo -e "ENVIRONNEMENT : DEV"
	trap "echo DEBUG $LINENO" DEBUG
	trap "terminer 'via TRAP' SIGINT" SIGINT
fi


# DB Config
export PGPASSWORD=Freedom4What
export SCHEMA=primmo_bash_${ENV}
export DB=primmo_yannick
export PG_USER=yannick

export email_test_0=yannick9letallec@gmail.com
export email_test_1=kolenmen.yannick@gmail.com

reservation_delai_validite="interval( 45 days)" 
# Ne pas effacer la ligne suivante ...
# export file_copy_path=/var/lib/pgsql/data/CHARGES/Scripts/TEST/Files/INDIVIDUELLE


# 1st : verification des dépendances
verifier_dependances(){
	declare -a deps=( gum mutt figlet cowsay psql pg_dump pandoc )
	for d in ${deps[@]}; do
		if ! command -p type ${d} &> /dev/null 
		then
			echo -e "[ KO ] - The following dependency is missing : ${d}"
			exit 1
		fi
	done
}
verifier_dependances


ajouter_location_form () {
	unset location
	declare -ga location

	location[1]="$1" # id_new_personas
	location[2]="$2" # id_actif
	location[3]="$3" # id_resa
	location[4]=$( psql -U ${PG_USER} -d $DB -tc "select concat( label, ':', id ) from ${SCHEMA}.type_bail;" | gum choose --label-delimiter=':' --header='Type de Bail ? ' )
	location[5]=$( gum input --placeholder "Date début bail ( YYYY-MM-DD ) ?" )
	location[6]=$( gum input --placeholder "Montant Loyer Net ( Hors Charge ) ?" )
	location[8]=$( gum input --placeholder "Montant Caution ?" )
	location[7]=$( gum input --placeholder "Montant Charge ?" )
	location[9]=$( gum input --placeholder "Caution verséée en N fois ?" --value='1' )
	location[10]=$( gum write --strip-ansi --prompt "AJouter une description / note à la nouvelle location ?" )

	# bash parameter expansion & string replacement / substitution
	location=("${location[@]/#/\'}")
	location=("${location[@]/%/\'}")
}


# la fonction gère les rôles applicatifs ( locataire, caution ... )
ajouter_personas_form () {
	unset personas
	declare -ga personas
	sql="SELECT concat( enumlabel, ':', enumlabel )
		FROM pg_enum
		JOIN pg_type ON pg_enum.enumtypid = pg_type.oid
		WHERE pg_type.typname = 'denomination' and typnamespace = to_regnamespace( '$SCHEMA' )
		ORDER BY concat( enumlabel, ':', enumlabel );" 
	personas[1]=$( psql -U ${PG_USER} -d $DB -tc "$sql" | gum choose --label-delimiter=':' --header='Dénomination ?' )
	

	if [[ -n $1 && $1 = 'locataire' ]]; then
		personas[2]='locataire'
	else
		sql="SELECT concat( enumlabel, ':', enumlabel )
				FROM pg_enum
				JOIN pg_type ON pg_enum.enumtypid = pg_type.oid
				WHERE pg_type.typname = 'app_role' and typnamespace = to_regnamespace( '$SCHEMA' ) and enumlabel != 'locataire'
				ORDER BY concat( enumlabel, ':', enumlabel );"

		personas[2]=$( psql -U ${PG_USER} -d $DB -tc "$sql" | gum choose --label-delimiter=':' --header='Rôle ? ' )
	fi
	personas[3]=$( gum input --placeholder "Nom ?" )
	personas[4]=$( gum input --placeholder "Prénom ?" )
	personas[5]=$( gum input --placeholder "Email ?" )
	personas[6]=$( gum write --prompt "Activité / Profil du locataire à ajouter ?" )
	personas[7]=$( gum write --strip-ansi --prompt "AJouter une description / note au nouveau membre ?" )

	# on place chaque element du tableau entre quotes - \ mandatory in script mode ( not in interactive mode )
	personas=("${personas[@]/#/\'}")
	personas=("${personas[@]/%/\'}")
}


# init the cowsay img files
declare -txa cow_img_list
cow_img_list=( $( ls /usr/share/cowsay/cows ) )

nil_data(){
	# TODO : play with cowsay 
	# 	eyes ( -e + 2 chars )
	#	dead ( -d ) -- ko with random ascii images
	msg="No Data - ${*}"
	fort=$( fortune )
	msg="${msg}  ${fort}" 

	cow_img_ind=$(( $RANDOM % ${#cow_img_list[*]} ))

	cowsay -f ${cow_img_list[$cow_img_ind]} "${msg}" | lolcat
}

lister_propriete(){
	psql -U ${PG_USER} -d $DB --csv -tc "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété :" --label-delimiter=":"
}

propriete_choisir (){
	psql -U ${PG_USER} -d $DB --csv -tc "select concat( label, ':', id ) from ${SCHEMA}.bien" | gum choose --header="Choisissez la propriété :" --label-delimiter=":" 
}

actif_lister(){
	sql="select label, concat( surface, ' m2' ), est_a_assurer, note from ${SCHEMA}.actif " 

	if [[ -n $1 ]]; then
		sql="${sql} where fk_bien = $1"
	fi

	res=$( psql -U ${PG_USER} -d $DB --csv -tc "${sql}" )

	test_nil "${res}" "LABEL,SURFACE,A ASSURER,NOTE" actif
}

display_or_nil () {
	local data="${1}"
	local cols="${2}"
	local domain="${3}"
	local print="${4}"


	if [[ -n ${1} ]]
	then 
		echo -e "${data}" | gum table --columns="${2}" ${print} # --widths='30,30,10,180' 
	else
		nil_data "Aucun(e) ${domain^^} trouvé(e)"
	fi
}

choose_or_nil () {
	local data="${1}"
	local head="${2}"
	local domain="${3}"
	local options="${4}"

	if [[ -n ${1} ]]
	then 
		echo -e "${data}" | gum choose --header="${head}" --label-delimiter=':' ${4}
	else
		nil_data "Aucun(e) ${domain^^} trouvé(e)"
	fi
}

choisir_actif_pour_statut_inventaire(){
	sql="select concat_ws( ' ', label, ':', id ) note from ${SCHEMA}.actif a where 1=1 " 

	if [[ -n $1 ]]; then
		sql="${sql} and fk_bien = $1"
	fi

	sql="${sql} and est_inventaire_complet = $2"
	sql="${sql} order by label"

	psql -U ${PG_USER} -d $DB --csv -tc "${sql}" | gum choose --header="Choisissez l'actif dont l'inventaire est complet : " --label-delimiter=":" 
}

verifier_ulid(){
	ulid=${1}
	if [ ${#ulid} -ne 26 ];
	then	
		if ! gum confirm "Réessayer ? ( Merci de rentrer une valeur valide. Format : non null, correspondant à un identifiant ( 26 caractères )."
		then
			exec "$0"
		fi
	fi
}

verifier_date(){
	# GREP Works With FILES !!!! Use SED for variables or hack with process substitution
	# || [ ! grep -E '[0-9]{4}-[0-9]{2}-[0-9]{2}' <( echo "${1}" ) ]
	if [ -z "${1}" ] || ! grep -E '[0-9]{4}-[0-9]{2}-[0-9]{2}' < <( echo "${1}" );
	then	
		echo -e "Date : Format non valide ..."
		if ! gum confirm "Réessayer ? ( Merci de rentrer une date valide. Format iattendu : AAAA-MM-JJ )."
		then
			exec "$0" 
		else 
			return 1
		fi
	else
		return 0
	fi
}

verifier_id_actif(){
	id_actif=${1}
	if [[ ${#id_actif} =~ [0-9]* ]];
	then	
		if ! gum confirm "Réessayer ? ( Merci de rentrer une valeur valide ( non null, et correspondant à un identifiant ( d'actif : numeric uniquement ) ))"
		then
			exec "$0"
		fi
	fi
}

# arg 1 : message informatif
# arg 2 : astuce ou message complémentaire
confirm_action(){
	gum style --foreground 212 --border-foreground 212 \
		--border double --align center --width 150 \
		--margin "1 2" --padding "2 4" \
		$1

	if [ $# -eq 2 ] 
	then
	gum style --foreground 212 --border-foreground 212 \
		--border double --align center --width 50 \
		--margin "1 2" --padding "2 4" \
		$2
	fi
}
export -f confirm_action

# arg 1 : error type
# arg 2 : error msg
error(){
	gum log --structured --level error $1
	gum style --foreground 212 --border-foreground 212 \
		--border double --align center --width 150 \
		--margin "1 2" --padding "2 4" \
		$2
}

terminer(){
	gum style --foreground 212 --border-foreground 212 \
		--border double --align center --width 150 \
		--margin "1 2" --padding "2 4" \
		$1

# PG/psql 'hack' to avoid interactive pwd prompt
# needs reset for obvious security reasons
	if [ -f tmp_result ];
	then
		rm tmp_result
	fi

	unset $PGPASSWORD
	exit
}


# QUITTANCE DOMAIN
generer_quittance_io(){
	echo -e "[D] : FUNCTION generer_quittance_io"

	psql -U ${PG_USER} -d ${DB} -F'|' -P format=unaligned -tc "$1" | while IFS='|' read -r periode fichier nom_fichier; do
		# quittance_nom_fichier=quittance_loc_id_${loc_id}${nom_prenom}${periode}.pdf

		# bash adds a space from outer space, what's going on ?
		# quittance_nom_fichier=$( echo "${quittance_nom_fichier}" | sed 's/ //g' )
	
		# echo $quittance_nom_fichier

		echo -e "Création Quittance en cours : ${periode}" 
		echo -e ${fichier} | pandoc --wrap=preserve -f markdown_strict -t pdf -o "${quittance_dest_repo}/${nom_fichier}" 
		if [ $? -eq 0 ] 
		then
			confirm_action "OK : ${nom_fichier}" ${er}
		else
			error  "KO : Génération de la quittance ( ${nom_fichier} ) :" "$er"
		fi
	done
								
		
}
