import { Document } from './document'

export interface Actif {
	id_actif: string,
	label: string,
	fk_id_type_actif: string,
	fk_id_groupe_physique?: string,
	numero_numbererne?: number,
	adresse?: any,
	surface: number,
	surface_carrez?: number,
	est_en_demembrement: boolean,
	est_copropriete: boolean,
	est_monument_historique: boolean,
	a_permis_de_louer: boolean,
	compte_caf_bailleur?: string,
	ts_date_achat: string,
	numero_fiscal?: string,
	note?: string
	document?: Document[] | null,
	references_cadastrales?: string[] | null
}
