#!/bin/bash
#
## SPECIFIC : use of exec to relaunch the script ... kinda loop ... hack of flow control /// kinda goto
## TODO :
#	Modularisation
#	Charges / Régularisation : par (co)locataire ... filtrage par bien inutile

# import des constantes et fonctions
. ./COLOCATION_utils.sh
. COLOCATION_propriete.sh

# ############### TMP WORK ZONE
#############################

ACTION_phrase="Que souhaitez vous faire ?"
DOMAINE=$(gum choose --label-delimiter=':' --header="Quel domaine métier souhaitez-vous travailler ?" "Propriétés:1" "Colocataires:2" "Charges Collectives:3" "Régularisation:4"  "Quittances:5" "Assurances:6" "Reporting:7" "Quitter:8" )
QUITTER=false

welcome () {

	case $DOMAINE in
		1)
			echo "Dans : PROPRIETES"
			propriete
			;;

		2)
			echo "Dans : LOCATAIRES"
			. COLOCATION_locataire.sh
			locataire
			;;
		3)
			echo "Dans : CHARGES COLLECTIVES"
			. ./COLOCATION_charge.sh
			charge
			;;

		4)
			echo "Dans : REGULARISATIONS"
			. ./COLOCATION_regularisation.sh
			regularisation
			;;
		5)
			echo "Dans : QUITTANCES"
			. ./COLOCATION_quittance.sh
			quittance
			;;
		6)
			echo "Dans : ASSURANCES"
			. ./COLOCATION_assurance.sh
			assurance
			;;
		7)
			echo "Dans : REPORTINGS"
			. ./COLOCATION_reporting.sh
			reporting
			;;
		8)
			QUITTER=true
			terminer "BYE !!"
			;;
	esac
}


welcome

