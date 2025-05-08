import { Component, ViewChild } from '@angular/core';
import { NgIf } from '@angular/common';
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

	reservation: boolean = false

	listeTypesDocument: any[] = []
	listeActifDisponible: any[] = []
	listeLocataireStatutInterne: any[] = []
	listeLocataireSituationPro: any[] = []

	documents!: File[] 
	mapDocumentToTypeDocument: Map<string, string> = new Map()

	locataireAjoutForm = new FormGroup({
		id_actif: new FormControl( null, [Validators.required] ),
		situation_pro: new FormControl( 1, [] ),
		statut_interne: new FormControl( 1, [] ),
		nom: new FormControl( "", [] ),
		prenom: new FormControl( "", [] ),
		date_naissance: new FormControl( "", [] ),
		visa_visale: new FormControl( null, [] ),
		identifiant_caf: new FormControl( null, [] ),
		a_tutelle: new FormControl( false, [] ),
		a_curatelle: new FormControl( false, [] ),
		a_caution_personnelle: new FormControl( false, [] ),
		est_reservataire: new FormControl( false, [] ),
		montant_reservation: new FormControl( 100.00, [] ),
		date_reservation: new FormControl( new Date().toISOString().split( "T" )[ 0 ], [] ),
		duree_reservation: new FormControl( 30, [] ),
		note: new FormControl( null, [] ),
		associe_a: new FormControl( null, [] ),
	})

	ngOnInit(){
		console.log( "AJOUT LOCATAIRE ( OnInit ) : SNAPSHOT DATA" )
		console.dir( this.route.snapshot.data )

		this.listeActifDisponible = this.route.snapshot.data['listeActifDisponible']['rows']
		this.listeTypesDocument = this.route.snapshot.data['listeTypesDocument']['rows']
		this.listeLocataireSituationPro = this.route.snapshot.data['listeLocataireSituationPro']['rows']
		this.listeLocataireStatutInterne = this.route.snapshot.data['listeLocataireStatutInterne']['rows']

		console.log( this.listeLocataireSituationPro )
	}

	submitLocataireAjoutForm(){
		console.log( "Ajout Locataire :  submitLocataireAjouter" ) 
		console.log( this.documents )
		console.log( this.locataireAjoutForm )

		let form = this.locataireAjoutForm.value

		let c =  JSON.parse( `${ localStorage.getItem( 'user' ) }` )
		console.log( c )

		Object.defineProperty( form, 'COMPTE', {
		       value: c.user.compte,
		       writable: false,
		       enumerable: true,
		       configurable: false,
		})

		if( !form.est_reservataire ){
			form.montant_reservation = null
			form.duree_reservation = null
			form.date_reservation = null
		}

		this.mapDocumentToTypeDocument.forEach( (e, i ) => {
			Object.defineProperty( form, i, { // e = document name
				value: e, // value - id_type_document
				writable: false,
				enumerable: true,
				configurable: true
			})
		})

		// transformation du FormGroupd'angular en FormData ( HTML natif )
		let f = new FormData ( )

		for( const [k, v ] of Object.entries( form )){
			console.log( "K: " + k + ", V: " + v ) 
			f.append( k, v as string )
		}

		if( this.documents?.length ){
			this.documents.forEach( ( d,i ) => {
				let filename
				d.name.includes( " " ) 
					? filename = d.name.replace( / /g, "_" ) 
					: filename = d.name

				f.append( "file_" + i, d, filename )
				console.dir( d )
			})
		}

		console.dir( form )
		this.locataireService.ajouterLocataire( f ).subscribe(
			( response: any ) => {
			}, 
			( error: any ) => {
			}
		)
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
	updateReservationStatut(){
		console.log( this.reservation )
		this.reservation = !this.reservation
	}
}
