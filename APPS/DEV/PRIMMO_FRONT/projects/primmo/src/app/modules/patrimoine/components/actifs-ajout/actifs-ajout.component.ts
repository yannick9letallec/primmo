import { Component } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'
import { ActivatedRoute } from '@angular/router';

import { PatrimoineService } from '../../../../services/patrimoine.service';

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

	constructor( private patrimoineService: PatrimoineService, private route: ActivatedRoute ){ }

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
		fk_type_actif: new FormControl( "", []),
		fk_groupe_physique: new FormControl( null, []),
		surface: new FormControl( null, []),
		surface_carrez: new FormControl( null, []),
		adresse: new FormControl( null, []),
		numero_interne: new FormControl( null, []),
		numero_fiscal: new FormControl( null, []),
		compte_caf_bailleur: new FormControl( null, []),
		ts_date_achat: new FormControl( null, []),
		est_monument_historique: new FormControl( false, []),
		est_en_demembrement: new FormControl( false, []),
		est_copropriete: new FormControl( false, []),
		a_permis_de_louer: new FormControl( false, []),
		note: new FormControl( null, []),
		reference_cadastrale: new FormControl( "", []), // chips ?
		documents: new FormControl( "", []), // Nombre de champs variable ...
		fk_type_exploitation: new FormControl( null, []),
		fk_type_detention: new FormControl( null, [])
	})

	submitActifAjoutForm(){
		console.log( "Ajout ACTIF :  submitActifAjoutForm" ) 
		console.log( this.actifAjoutForm )

		let formData = this.actifAjoutForm.value 

		this.patrimoineService.ajouterActif( formData ).subscribe( ( data ) => {

		})
	}
}
