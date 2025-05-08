import { Component } from '@angular/core'
import { Location } from '@angular/common';

import { ActivatedRoute, Router } from '@angular/router';

import { LocataireService } from '../../../services/locataire.service'
import { Locataire } from '../../../domain/locataire'

@Component({
  selector: 'locataires',
  templateUrl: './locataires.component.html',
  styleUrl: './locataires.component.sass'
})
export class LocatairesComponent {

	locataires!: Locataire[]

	expanded: boolean = false
	expandedRows: any = {}

	constructor( private locataireService: LocataireService, private router: Router, private route: ActivatedRoute, private location: Location ){}

	ngOnInit(): void {
		  console.log( 'OnInit : Locataire Component' )
		  console.dir( this.route.snapshot )

		  this.locataires = this.route.snapshot.data['listeLocataires']['rows']
	}

	supprimerLocataire( id: string ): void {
	  console.log( 'Locataire à Supprimer : ', id )

	  this.locataireService.supprimerLocataire( id ).subscribe(
	    ( response: any ) => {
	        console.log( "Supprimer Locataire : Retour API ..." )
		 this.locataireService.listerLocataires().subscribe(
			( response: any ) => {
				console.dir( response )
				this.locataires = response.rows
			}, 
			( error: any ) => {
				console.dir( error )
			}
		)

		if( !response.includes( "ERROR" )){
			console.log( "OK : Suppression du Locataire : " + id )
			console.log( response )
		} else {
			console.error( "ERROR : Suppression Locataire" + id )
		}
	    }, 
	    ( error: any ) => {
		    console.error( 'ERROR : ')
		    console.dir (error )
	    }
	  )
	}

	onRowExpand(e: any ): void {
		console.log( "FUNCTION : OnRowExpand", e )

		let id = e.data.id_locataire 

		this.locataireService.listerLocataireDetails( id ).subscribe(
			( response: any ) => {
				console.log( "listerLocataireDetails", id, response )
				console.dir( this.locataires )

				let index = this.locataires.findIndex( ( elem: any ) => elem.id_locataire === id )

				this.locataires [ index ] = { ...this.locataires[ index ], ...response.aux_data } 
				console.dir( this.locataires[ index ] )
			},
			( error: any ) => {
				console.log( "listerLocataireDetails", error )
			}
		)
		this.expanded = !this.expanded
	}
	onRowCollapse( e: any ): void {
		console.log( "FUNCTION : OnRowCollapse", e )
		this.expanded = !this.expanded
	}


}
