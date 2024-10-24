import { Component, ViewChild } from '@angular/core';
import { FormGroup, FormArray, FormControl, Validators } from '@angular/forms'
import { ActivatedRoute } from '@angular/router';

import { LocataireService } from '../../../../services/locataire.service'
import { Locataire } from '../../../../domain/locataire'

import { PartageComponent } from '../../../document/components/partage/partage.component';

@Component({
  selector: 'app-locataires-ajout',
  templateUrl: './locataires-ajout.component.html',
  styleUrl: './locataires-ajout.component.sass'
})
export class LocatairesAjoutComponent {
	constructor( private locataireService: LocataireService, private route: ActivatedRoute ){}

	@ViewChild(PartageComponent) partageDocument!: PartageComponent;

	listeTypesDocument: any[] = []
	listeLocataireStatutInterne: any[] = []
	listeLocataireSituationPro: any[] = []

	documents!: File[] 
	mapDocumentToTypeDocument: Map<string, string> = new Map()

	locataireAjoutForm = new FormGroup({
		nom: new FormControl( "", [] ),
		prenom: new FormControl( "", [] ),
		date_naissance: new FormControl( "", [] ),
		visa_visale: new FormControl( "", [] ),
		numero_caf: new FormControl( "", [] ),
		a_tutelle: new FormControl( "", [] ),
		a_curatelle: new FormControl( "", [] ),
		a_caution_personnelle: new FormControl( "", [] ),
		situation_pro: new FormControl( "", [] ),
		statut_interne: new FormControl( "", [] ),
		note: new FormControl( "", [] ),
	})

	ngOnInit(){
		console.log( "AJOUT LOCATAIRE ( OnInit ) : SNAPSHOT DATA" )
		console.dir( this.route.snapshot.data )

		this.listeTypesDocument = this.route.snapshot.data['listeTypesDocument']['rows']
		this.listeLocataireSituationPro = this.route.snapshot.data['listeLocataireSituationPro']['rows']
		this.listeLocataireStatutInterne = this.route.snapshot.data['listeLocataireStatutInterne']['rows']

		console.log( this.listeLocataireSituationPro )
	}

	submitLocataireAjoutForm(){
	}

	handleDocuments( e: any ){
		console.log( "LOCATAIRE : ADD DOCUMENTS" )
		console.dir( e )	       

		this.documents = e

		console.dir( this.documents )	       
	}
	
	handleTypeDocument( e: any ){
		console.log( "LOCATAIRE : MAP TYPE DOCUMENTS TO DOCUMENT" )
		console.dir( e )	       

		this.mapDocumentToTypeDocument.set( e.document_name, e.id_type_document )

		console.dir( this.mapDocumentToTypeDocument )	       
	}
}
