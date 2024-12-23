export interface Equipement {
	id_equipement: string,
	label: string,
	reference?: string,
	prix_achat?: number,
	marque?: string,
	date_achat?: any,
	categorie_equipement: string,
	numero_serie?: string,
	note?: string,
	est_entretient_obligatoire: string 
	documents?: [ object ],
	etats?: [ object ],
	associations?: [ object ]
}
