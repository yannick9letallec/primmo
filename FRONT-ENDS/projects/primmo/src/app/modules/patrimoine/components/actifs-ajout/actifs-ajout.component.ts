import { Component } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'
import { ActivatedRoute } from '@angular/router';

import { Actif } from '../../../../domain/actif'
import { GroupePhysique } from '../../../../domain/groupe_physique'
import { GroupeLogique } from '../../../../domain/groupe_logique'

@Component({
  selector: 'app-actifs-ajout',
  templateUrl: './actifs-ajout.component.html',
  styleUrl: './actifs-ajout.component.sass'
})
export class ActifsAjoutComponent {

	actifs: Actif[] = []
	typesActif: any[] = []
	typesDetention: any[] = []
	typesExploitation: any[] = []
	groupesLogiques: GroupeLogique [] = []
	groupesPhysiques: GroupePhysique [] = []
	
	groupesLogiquesExiste: boolean = false
	groupesPhysiquesExiste: boolean = false

	constructor( private route: ActivatedRoute ){ }

	ngOnInit(){
		console.log( "AJOUT ACTIF ( OnInit ) : SNAPSHOT DATA" )
		console.dir( this.route.snapshot.data )

		this.typesActif = this.route.snapshot.data['listeTypesActif']['rows']
		this.typesDetention = this.route.snapshot.data['listeTypesDetention']['rows']
		this.typesExploitation = this.route.snapshot.data['listeTypesExploitation']['rows']
		this.groupesLogiques = this.route.snapshot.data['listeGroupesLogiques']['rows']
		this.groupesPhysiques = this.route.snapshot.data['listeGroupesPhysiques']['rows']

	}

	actifAjoutForm = new FormGroup({
		label : new FormControl( "", [
			Validators.required,
			Validators.minLength(5 )
		]),
		type_actif: new FormControl( "", []),
		surface: new FormControl( "", []),
		surface_carrez: new FormControl( "", []),
		numero_interne: new FormControl( "", []),
		numero_fiscal: new FormControl( "", []),
		compte_caf_bailleur: new FormControl( "", []),
		date_achat: new FormControl( "", []),
		fk_groupe_physique: new FormControl( "", []),
		est_monument_historique: new FormControl( "", []),
		est_en_demembrement: new FormControl( "", []),
		est_copropriete: new FormControl( "", []),
		a_permis_de_louer: new FormControl( "", []),
		note: new FormControl( "", []),
		references_cadastrales: new FormControl( "", []), // chips ?
		documents: new FormControl( "", []), // Nombre de champs variable ...
		type_detention: new FormControl( "", []),
		type_exploitation: new FormControl( "", []),
	})

	submitActifAjoutForm(){
		console.log( "Ajout ACTIF :  submitActifAjoutForm" ) 
		console.log( this.actifAjoutForm )
	}
}
