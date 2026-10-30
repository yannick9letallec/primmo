FLUX OUT :

TRIGGER / location sur colonne montant_caution_restituee :
	- rbst caution ( 
		- si upd location v -> créer un flux sortant
		- si retenue > commenter
	- avance treso ( 6 mois ) et départ après 3 mois :		
		- si ( date_fin_bil ou date_liberation ) et avance_treso_dispo > 0 
			- rbst avance_treso
			
- depart avant fin de bail et relocation ( TRIGGER )
	- ECHOIR / ECHU ?
	- date fin de bail = NOOP / cas normal, loyer du jusqu''à la cloture du bail
	- si date_liberation_paiement NOT NULL 
		- si mois complet percu
			rbst = mois_complet - prorata ( data_liberation )
			
			

FLUX IN :

			
INITIAL :
- réservation ou pas ( pas de soucis à ce niveau / RIB / CHEQUE / WEERO / )
- 1er paiement ( si réservation la déduire de la caution ( évite le cas particulier ou le prorata de loyer du est inferieur à la reservation )



- paiement en prémature :
	- ECHOIR : en fin de mois pour la periode suivante
	- ECHU : fin du mois en cours
	- gestion > considérer le paiement comme une avance de tréso qui sera consommée lorsque la période sera due
- surpaiement
	- un locataire souhaite regler 6 mois d''un coup par exemple


- paiement initial :
	- avec / sans reservation
		- cas ou le prorata de loyer < à la reservation
	- un paiement important pour le premier
		- loyer
		- caution
		- avec reservation / sans reservation
	
	
- paiement partiel ( evenement ) :
	- ECHOIR / ECHU
	- 1 ( ou plusieurs jusqu''à complétude ) hors période defaut -> OK
	- en periode defaut -> KO ( defaut )
	
- restitution de la caution
	- avec retenue ( human IN loop )
	- sans retenue ( automatique )
	- reserve ?
	
- restitution de la reserve dispo ( dependante ou pas de la caution ? )
	- avec retenue ( human IN loop )
	- sans retenue ( automatique )
	

	
TABLES A SUIVRE :
	- paiement
	
	
Numéroter les cas de test.
Associer les tables a suivre / tester.