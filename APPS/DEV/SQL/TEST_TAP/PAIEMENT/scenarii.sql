FLUX OUT :

- rbst caution ( TRIGGER / location sur colonne montant_caution_restituee ):
	- si upd location v -> créer un flux sortant
	- si retenue > commenter
- depart avant fin de bail et relocation ( TRIGGER )
	- ECHOIR / ECHU ?
	- date fin de bail = NOOP / cas normal, loyer du jusqu''à la cloture du bail
	- si date_liberation_paiement NOT NULL 
		- si mois complet percu
			rbst = mois_complet - prorata ( data_liberation )
			
			
- avance treso ( 6 mois ) et départ après 3 mois
	- 
	- si ( date_fin_bil ou date_liberation ) et avance_treso_dispo > 0 
		- rbst avance_treso