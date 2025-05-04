#!/bin/bash
#
# DB Config
ENV=test

SCHEMA=test
DB=test_0
SCHEMA=test
USER=yannick
email_test=yannick9letallec@gmail.com
file_copy_path=/var/lib/pgsql/data/CHARGES/Scripts/TEST/Files/INDIVIDUELLE
export PGPASSWORD=Freedom4What


# arg 1 : message informatif
# arg 2 : astuce ou message complémentaire
confirm_action(){
	gum style --foreground 212 --border-foreground 212 \
		--border double --align center --width 50 \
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

# arg 1 : error type
# arg 2 : error msg
error(){
	gum log --structured --level error $1
	gum style --foreground 212 --border-foreground 212 \
		--border double --align center --width 50 \
		--margin "1 2" --padding "2 4" \
		$2
}

end(){
	gum style --foreground 212 --border-foreground 212 \
		--border double --align center --width 50 \
		--margin "1 2" --padding "2 4" \
		$1
}


# QUITTANCE DOMAIN
export -f confirm_action
