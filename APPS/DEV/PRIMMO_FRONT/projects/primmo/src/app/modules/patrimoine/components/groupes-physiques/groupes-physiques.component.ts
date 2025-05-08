import { Component, ViewEncapsulation } from '@angular/core';
import { ActivatedRoute } from '@angular/router';
import { PatrimoineService } from '../../../../services/patrimoine.service'
import { TableModule } from 'primeng/table';
import { GroupePhysique } from '../../../../domain/groupe_physique'

@Component({
  selector: 'app-groupes-physiques',
  templateUrl: './groupes-physiques.component.html',
  styleUrl: './groupes-physiques.component.sass'
})
export class GroupesPhysiquesComponent {
	groupesPhysiques: GroupePhysique[] = []
	groupesPhysiquesExiste: boolean = false

	constructor( private patrimoineService: PatrimoineService, private route: ActivatedRoute ){}

  ngOnInit(): void {
	  console.log( "Groupe Physique OnInit" )
	  this.groupesPhysiques = this.route.snapshot.data['listeGroupesPhysiques']['rows']

	  this.estGroupesPhysiquesExistant() 

	  console.log( 'Groupe Physique EXiste ? :' )
	  console.log(this.groupesPhysiquesExiste )
  }

  estGroupesPhysiquesExistant(){ 
	this.groupesPhysiquesExiste = this.groupesPhysiques.length > 0 ? true : false 
  }

  supprimerGroupePhysique( id: string ){
 	console.log( "Groupe Physique : DELETE", id ) 

	this.patrimoineService.supprimerGroupePhysique( id ).subscribe(
	    ( response: any ) => {
		    console.log( response, response[0] )

		    this.groupesPhysiques = this.groupesPhysiques.filter( ( gl: any ) => gl.id_groupe_physique != response[0] )
		  
		    this.estGroupesPhysiquesExistant() 
	    }, 
	    ( error: any ) => {
		    console.log( 'ERROR : ' + error )
	    }
	)
  }

}
