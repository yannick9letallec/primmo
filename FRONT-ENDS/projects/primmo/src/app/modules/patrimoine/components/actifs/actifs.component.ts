import { Component } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'

import { ActivatedRoute } from '@angular/router';
import { PatrimoineService } from '../../../../services/patrimoine.service'

import { Actif } from '../../../../domain/actif';
import { GroupePhysique } from '../../../../domain/groupe_physique'
import { GroupeLogique } from '../../../../domain/groupe_logique'

@Component({
  selector: 'app-actifs',
  templateUrl: './actifs.component.html',
  styleUrl: './actifs.component.sass'
})
export class ActifsComponent {
	 constructor ( private patrimoineService: PatrimoineService, private route: ActivatedRoute ){
	 }

	// groupesLogiques: GroupeLogique[] = []
	// groupesPhysiques: GroupePhysique[] = []
	actifs: Actif[] = []

	// groupesLogiquesExiste: boolean = false
	// groupesPhysiquesExiste: boolean = false
	actifExiste: boolean = false

	  ngOnInit(): void {
		  console.log( 'OnInit : Actif Component' )
		  console.dir( this.route.snapshot )

		  this.actifs = this.route.snapshot.data['listeActifs']['rows']
		  
		  this.actifsSontPresents();
		  console.log( this.actifExiste );
		  // this.groupesLogiques = this.route.snapshot.data['listeGroupesLogiques']['rows']
		  // this.groupesPhysiques = this.route.snapshot.data['listeGroupesPhysiques']['rows']
	  }

	  supprimerActif( id: string ){
		console.log( "Actif : SUPPRIMER", id ) 

		this.patrimoineService.supprimerActif( id ).subscribe(
		    ( response: any ) => {
			    console.log( response, response[0] )

			    this.actifs = this.actifs.filter( ( gl: any ) => gl.id_actif != response[0] )
			  
			    this.actifsSontPresents() 
		    }, 
		    ( error: any ) => {
			    console.log( 'ERROR : ' + error )
		    }
		)
	  }

	actifsSontPresents(): void{
		this.actifExiste = this.actifs.length > 0 ? true : false 
	}
}
