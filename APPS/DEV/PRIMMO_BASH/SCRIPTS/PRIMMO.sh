#!/bin/bash
#
## SPECIFIC : use of exec to relaunch the script ... kinda loop ... hack of flow control /// kinda goto
## TODO :
#	Modularisation
#	CRUD ( insert / alter data ) --- Time To Bashly ?
#	NIL ( Gestion des cas, avec absence de résultats )
#	Charges / Régularisation : par (co)locataire ... filtrage par bien inutile
#	ACTIFS :
#		Periode vacances / taux occupation

# import des constantes et fonctions
. ./PRIMMO_utils.sh
. ./PRIMMO_propriete.sh


# Un peu de flinquant / fun & clinquant ...
figlet -ktWc PRIMMO


if [[ ! $ENV = 'prod' ]]; then
	set -xve -o pipefail
fi


# ############### TMP WORK ZONE
#############################
echo -e "ALerte Assurance Locataire"
echo -e "Estimation des Régul"
echo -e "Réservation en cours"
echo -e "Caution à rembourser"
echo -e "Vérifier factures sont saisies""


ACTION_phrase="Que souhaitez vous faire ?"
DOMAINE=$(gum choose --label-delimiter=':' --header="Quel domaine métier souhaitez-vous travailler ?" "Propriétés:1" "Equipements:9" "Locataires:2" "Charges Collectives:3" "Régularisation:4"  "Quittances:5" "Assurances:6" "Reporting:7" "Quitter:8" )
QUITTER=false

welcome () {

	case $DOMAINE in
		1)
			echo "Dans : PROPRIETES"
			propriete
			;;

		2)
			echo "Dans : LOCATAIRES"
			. PRIMMO_locataire.sh
			locataire
			;;
		3)
			echo "Dans : CHARGES COLLECTIVES"
			. ./PRIMMO_charge.sh
			charge
			;;

		4)
			echo "Dans : REGULARISATIONS"
			. ./PRIMMO_regularisation.sh
			regularisation
			;;
		5)
			echo "Dans : QUITTANCES"
			. ./PRIMMO_quittance.sh
			quittance
			;;
		6)
			echo "Dans : ASSURANCES"
			. ./PRIMMO_assurance.sh
			assurance
			;;
		7)
			echo "Dans : REPORTINGS"
			. ./PRIMMO_reporting.sh
			reporting
			;;
		8)
			QUITTER=true
			terminer "BYE !!"
			;;
		9)
			echo "Dans : EQUIPEMENTS"
			. ./PRIMMO_equipement.sh
			equipement
			;;
		10)
			echo "Dans : DOCUMENTS"
			. ./PRIMMO_document.sh
			document
			;;
	esac
}


welcome

