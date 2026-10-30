RESERVATION ( concept d'amorce )
	- RAS

ENTREE :
	- démarrage du cycle de vie, des paiements et de la relation locataire
	- paiement spécifique
		- 1er loyer ou prorata
		- caution ( n fois )
		- SI reservation et à réintégrer ( a deduire de la caution )

	Si caution en N fois :
	affecter les paiements au loyer et à la caution

	ensuite normal ...

	sauf si retard ou insuffisance numéraire > ouverture defaut

1 - les flux s'accumulent sur les periodes dues ( ON essaye de mettre une periode_due en etat regle )
2 - si reserve disponible et qu'une nouvelle periode est due ON l'affecte au plus tot
3 - la caution peut etre reglée en plusieurs fois
4 - un defaut est ouvert si retart ( un paiement fractionné est possible ss defaut avant une date / periode specifique ) :
	- ouvert et cloture à rcp si paiement complet
	- ouvert et non cloture ( CYCLE de vie du defaut commence )
	- le defaut est verifié à chaque paiement et résulte de la somme des loyers_attendus - loyers_percus ( si = 0 > clorure, sinon maj encours, encours_max et est_periode_en_defaut )
5 - une reserve disponible et un defaut de paiement ne peuvent coexister ( la reserve doit etre purgée et affectée à une période due, pour minimiser le defaut )

SORTIE :
	- fin_bail OU date_liberation
	- rbst caution > avec commentaire si rbst <> montant caution
	- rbst avance treso > avec commentaire si rbst <> avance dispo 