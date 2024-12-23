import { Component,  ViewChild } from '@angular/core';
import { FormGroup, FormArray, FormControl, Validators } from '@angular/forms'
import { Router, ActivatedRoute } from '@angular/router';

import { Actif } from '../../../../domain/actif'

import { EquipementService } from '../../../../services/equipement.service';
import { PatrimoineService } from '../../../../services/patrimoine.service';

import { PartageComponent } from '../../../document/components/partage/partage.component';

@Component({
  selector: 'app-equipements-ajout',
  templateUrl: './equipements-ajout.component.html',
  styleUrl: './equipements-ajout.component.sass'
})
export class EquipementsAjoutComponent {

	constructor( private router: Router, private patrimoineService: PatrimoineService, private equipementService: EquipementService, private route: ActivatedRoute ){}

	@ViewChild(PartageComponent) partageDocument!: PartageComponent;

	domaine: number = 5 // equipement
	associer: boolean = false
	associerIsUntouched: boolean = true
	associerActif: boolean = false
	associerGroupePhysique: boolean = false

	documents!: File[] 

	associerChoix = [{
		label: 'Actif',
		value: 'Actif'
	},{
		label: 'Groupe Physique',
		value: 'GP'
	}]

	is_association_groupe_physique: boolean = false

	listeCategoriesEquipement: any[] = []
	listeEtatsEquipement: any[] = []
	listePeriodesEntretientEquipement: any[] = []
	listeActifs: Actif[] = []
	listeTypesDocument: any[] = []
	listeGroupesPhysiques: any[] = []

	listeActifsEmptyMessage = "Aucun actif enregistré pour le moment. Commencez par créer un actif."
	listeGroupesPhysiquesEmptyMessage = "Aucun groupe physique enregistré pour le moment. Commencez par créer un groupe physique."

	associerActifAide = "Associer un équipement à un actif ( un seul uniquement ) est possible, dans ce cas, l'équipement sera exclusivement associé à l'actif."
	associerGroupePhysiqueAide = "Associer un actif à un ( ou des ) groupe physique est possible, dans ce cas, l'équipement est partagé par défaut avec tous les actifs composant le / les groupe physique."

	mapDocumentToTypeDocument: Map<string, string> = new Map()

	equipementAjoutForm = new FormGroup({
		associer: new FormControl( false, [] ),
		choixTypeAssociation: new FormControl( "", []),
		actif: new FormControl( "", []),
		groupes_physiques: new FormControl( "", []),
		label : new FormControl( "TEST TIME", [
			Validators.required,
			Validators.minLength(5 )
		]),
		marque: new FormControl( "", []),
		vendu_par: new FormControl( "", []),
		page_web_produit: new FormControl( "", []),
		page_web_vendeur: new FormControl( "", []),
		etat: new FormControl( 1, [
			Validators.required,
		]),
		numero_serie: new FormControl( "", []),
		prix_achat: new FormControl( "", []),
		date_achat: new FormControl( "", []),
		date_mise_en_service: new FormControl( "", []),
		reference: new FormControl( "", []),
		note: new FormControl( "", []),
		est_entretient_obligatoire: new FormControl( false, []),
		fk_periodicite_entretient: new FormControl( 1, [Validators.required]),
		fk_categorie_equipement: new FormControl( 1, []),
	})


	ngOnInit(){
		console.log( "AJOUT EQUIPEMENT ( OnInit ) : SNAPSHOT DATA" )
		console.dir( this.route.snapshot.data )

		this.listeCategoriesEquipement = this.route.snapshot.data['listeCategoriesEquipement']['rows']
		this.listeEtatsEquipement = this.route.snapshot.data['listeEtatsEquipement']['rows']
		this.listePeriodesEntretientEquipement = this.route.snapshot.data['listePeriodesEntretientEquipement']['rows']
		this.listeTypesDocument = this.route.snapshot.data['listeTypesDocument']['rows']
	}

	switchAssocier(){
		console.log( this.associer )
		this.associer = !this.associer
		console.log( this.associer )
	}

	submitEquipementAjoutForm(){
		console.log( "Ajout Equipement :  submitEquipementAjoutForm" ) 
		console.log( this.documents )
		console.log( this.equipementAjoutForm )
		console.log( this.associer, this.is_association_groupe_physique )

		let form = this.equipementAjoutForm.value
		Object.defineProperty( form, 'associer', {
		       value: this.associer,
		       writable: false,
		       enumerable: true,
		       configurable: false,
		})
		Object.defineProperty( form, 'domaine', {
		       value: this.domaine,
		       writable: false,
		       enumerable: true,
		       configurable: false,
		})

		let c =  JSON.parse( `${ localStorage.getItem( 'user' ) }` )
		console.log( c )

		Object.defineProperty( form, 'COMPTE', {
		       value: c.user.compte,
		       writable: false,
		       enumerable: true,
		       configurable: false,
		})

		this.mapDocumentToTypeDocument.forEach( (e, i ) => {
			Object.defineProperty( form, i, { // e = document name
				value: e, // value - id_type_document
				writable: false,
				enumerable: true,
				configurable: true
			})
		})

		console.log( "form" )
		console.dir( form )

		
		// transformation du FormGroupd'angular en FormData ( HTML natif )
		let f = new FormData ( )
	
		for( const [k, v ] of Object.entries( form )){
			console.log( "K: " + k + ", V: " + v ) 
			f.append( k, v as string )
		}



		// Ajout des documents au formulaire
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
	       
		console.dir( f )

	    this.equipementService.ajouterEquipement( f ).subscribe(
		    ( response: any ) => {
			    console.log( f )

			if( !response.includes( "ERROR" )){
				// this.equipementAjoutForm.reset()
				this.router.navigate( ['/backoffice/equipements' ] )
			} else {
				console.log( "ERROR : Ajout Equipement" + response )
			}
		    }, 
		    ( error: any ) => {
			    console.log( 'ERROR : ')
			    console.dir (error )
		    }
	    )
	}
	
	swithAssocier( e:any ){
		console.log( "SWITCH ASSOCIER ...", this.associer )
		this.associer = !this.associer
		console.dir( e )

	}

	associerHandleEvent( e: any ){
		console.log( "ASSOCIER : SELECT BUTTON CHANGE FUNCTION )" )
		console.dir( e )
		console.log( e.option )
		console.dir( this.equipementAjoutForm )
		
		if( this.associerIsUntouched ) {
			console.log( 1 )
			if( e.index === 0 ){
				this.associerActif = true
			}
			if( e.index === 1 ){
				this.associerGroupePhysique = true
			}
			this.associerIsUntouched = false
		} else {
			console.log( 2 )
			this.associerActif = !this.associerActif
			this.associerGroupePhysique = !this.associerGroupePhysique
		}
		
		if( this.associerActif ){
			console.log( "OK" )
			this.patrimoineService.listerActif().subscribe( ( data: any ) => {
				let d = data.rows
				data.rows.length > 0 ? this.listeActifs = d : this.listeActifs = []
			})
		}
			
		if( this.associerGroupePhysique ){
			this.patrimoineService.listerGroupesPhysiques().subscribe( ( data: any) => {
				let d = data.rows
				data.rows.length > 0 ? this.listeGroupesPhysiques = d : this.listeGroupesPhysiques = []
			})
		}

		console.log( this.equipementAjoutForm )
	}

	handleDocuments( e: any ){
		console.log( "EQUIPEMENT : ADD DOCUMENTS" )
		console.dir( e )	       

		this.documents = e

		console.dir( this.documents )	       
	}
	
	handleTypeDocument( e: any ){
		console.log( "EQUIPEMENT : MAP TYPE DOCUMENTS TO DOCUMENT" )
		console.dir( e )	       

		this.mapDocumentToTypeDocument.set( e.document_name, e.id_type_document )

		console.dir( this.mapDocumentToTypeDocument )	       
	}
}
