import { Component, ViewEncapsulation } from '@angular/core';
import { ActivatedRoute } from '@angular/router';
import { PatrimoineService } from '../../../../services/patrimoine.service'
import { TableModule } from 'primeng/table';

import { GroupeLogique } from '../../../../domain/groupe_logique'

@Component({
  selector: 'app-groupes-logiques',
  templateUrl: './groupes-logiques.component.html',
  styleUrl: './groupes-logiques.component.sass'
})
export class GroupesLogiquesComponent {
	groupesLogiques: GroupeLogique[] = []
	groupesLogiquesExiste: boolean = false

	constructor( private patrimoineService: PatrimoineService, private route: ActivatedRoute ){}

  ngOnInit(): void {
	  console.log( "Groupe Logique OnInit" )
	  this.groupesLogiques = this.route.snapshot.data['listeGroupesLogiques']['rows']

	  this.estGroupesLogiquesExistant() 

	  console.log( 'Groupe Logique EXiste ? :' )
	  console.log(this.groupesLogiquesExiste )
  }

  estGroupesLogiquesExistant(){ 
	this.groupesLogiquesExiste = this.groupesLogiques.length > 0 ? true : false 
  }

  supprimerGroupeLogique( id: string ){
 	console.log( "Groupe Logique : DELETE", id ) 

	this.patrimoineService.supprimerGroupeLogique( id ).subscribe(
	    ( response: any ) => {
		    console.log( response, response[0] )

		    this.groupesLogiques = this.groupesLogiques.filter( ( gl: any ) => gl.id_groupe_logique != response[0] )
		  
		    this.estGroupesLogiquesExistant() 
	    }, 
	    ( error: any ) => {
		    console.log( 'ERROR : ' + error )
	    }
	)
  }

}
