import { Component } from '@angular/core';

import { ActivatedRoute, Router } from '@angular/router';
import { EquipementService } from '../../../services/equipement.service'
import { Equipement } from '../../../domain/equipement'

@Component({
  selector: 'app-equipements',
  templateUrl: './equipements.component.html',
  styleUrl: './equipements.component.sass'
})
export class EquipementsComponent {
	equipements: Equipement[] = []
	equipementExiste: boolean = false
	expanded: boolean = false
	expandedRows: any = {}

	constructor( private equipementService: EquipementService, private router: Router, private route: ActivatedRoute ){}

		  // this.groupesLogiques = this.route.snapshot.data['listeGroupesLogiques']['rows']
		  // this.groupesPhysiques = this.route.snapshot.data['listeGroupesPhysiques']['rows']
	ngOnInit(): void {
		  console.log( 'OnInit : Equipement Component' )
		  console.dir( this.route.snapshot )

		  this.equipements = this.route.snapshot.data['listeEquipements']['rows']

		  this.equipementsSontPresents();
		  console.log( this.equipementExiste );
	}

	equipementsSontPresents(): void{
		this.equipementExiste = this.equipements.length > 0 ? true : false 
	}

	supprimerEquipement( id: string ): void {
	  console.log( 'Equipement à Supprimer : ', id )

	  this.equipementService.supprimerEquipement( id ).subscribe(
	    ( response: any ) => {
	        console.log( "Supprimer Equipement : Retour API ..." )
		this.router.navigate( ['/backoffice/equipements' ] )

		if( !response.includes( "ERROR" )){
			// this.equipementAjoutForm.reset()
			console.log( "OK : Suppression de l' Equipement" + id )
			console.log( response )
		} else {
			console.error( "ERROR : Ajout Equipement" + id )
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

		let id = e.data.id_equipement 

		this.equipementService.listerEquipementDetails( id ).subscribe(
			( response: any ) => {
				console.log( "listerEquipementDetails", id, response )
				console.dir( this.equipements )

				let index = this.equipements.findIndex( elem => elem.id_equipement === id )

				this.equipements [ index ] = { ...this.equipements[ index ], ...response.aux_data } 
				console.dir( this.equipements[ index ] )
			},
			( error: any ) => {
				console.log( "listerEquipementDetails", error )
			}
		)
		this.expanded = !this.expanded
	}
	onRowCollapse( e: any ): void {
		console.log( "FUNCTION : OnRowCollapse", e )
		this.expanded = !this.expanded
	}
}
