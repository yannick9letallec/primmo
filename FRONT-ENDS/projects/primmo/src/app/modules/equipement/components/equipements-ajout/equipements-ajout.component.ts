import { Component } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'
import { ActivatedRoute } from '@angular/router';

import { EquipementService } from '../../../../services/equipement.service';

@Component({
  selector: 'app-equipements-ajout',
  templateUrl: './equipements-ajout.component.html',
  styleUrl: './equipements-ajout.component.sass'
})
export class EquipementsAjoutComponent {

	constructor( private equipementService: EquipementService, private route: ActivatedRoute ){}

	associer: boolean = false
	is_association_groupe_physique: boolean = false

	listeCategoriesEquipement: any[] = []
	listeEtatsEquipement: any[] = []
	listePeriodesEntretientEquipement: any[] = []

	equipementAjoutForm = new FormGroup({
		label : new FormControl( "", [
			Validators.required,
			Validators.minLength(5 )
		]),
		marque: new FormControl( "", []),
		etat: new FormControl( "", [
			Validators.required,
		]),
		numero_serie: new FormControl( "", []),
		prix_achat: new FormControl( "", []),
		date_achat: new FormControl( "", []),
		date_mise_en_service: new FormControl( "", []),
		reference: new FormControl( "", []),
		est_entretient_obligatoire: new FormControl( false, []),
		fk_periodicite_entretient: new FormControl( "", []),
		fk_categorie_equipement: new FormControl( "", []),
	})


	ngOnInit(){
		console.log( "AJOUT EQUIPEMENT ( OnInit ) : SNAPSHOT DATA" )
		console.dir( this.route.snapshot.data )

		this.listeCategoriesEquipement = this.route.snapshot.data['listeCategoriesEquipement']['rows']
		this.listeEtatsEquipement = this.route.snapshot.data['listeEtatsEquipement']['rows']
		this.listePeriodesEntretientEquipement = this.route.snapshot.data['listePeriodesEntretientEquipement']['rows']
	}

	switchAssocier(){
		console.log( this.associer )
		this.associer = !this.associer
		console.log( this.associer )
	}

	switchAssociation(){
		console.log( this.is_association_groupe_physique )
		this.associer = !this.is_association_groupe_physique
		console.log( this.is_association_groupe_physique )
	}

	submitEquipementAjoutForm(){
		console.log( "Ajout Equipement :  submitEquipementAjoutForm" ) 
		console.log( this.equipementAjoutForm )
		console.log( this.associer, this.is_association_groupe_physique )

		let formData = this.equipementAjoutForm.value
		Object.defineProperty( formData, 'associer', {
		       value: this.associer,
		       writable: false,
		       configurable: true,
		       enumerable: true
		})


		/*
	    this.equipementService.ajouterEquipement( formData ).subscribe(
		    ( response: any ) => {
			    console.log( formData )

			if( !response.includes( "ERROR" )){
				this.equipementAjoutForm.reset()
			} else {
				console.log( "ERROR : Ajout Equipement" + response )
			}
		    }, 
		    ( error: any ) => {
			    console.log( 'ERROR : ')
			    console.dir (error )
		    }
	    )
	   */
	}

}
