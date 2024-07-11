import { Component, OnInit } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'
import { ActivatedRoute } from '@angular/router';
import { GroupeLogiqueService } from '../../../../services/groupe-logique.service'


@Component({
  selector: 'groupes-logiques-ajout',
  templateUrl: './groupes-logiques-ajout.component.html',
  styleUrl: './groupes-logiques-ajout.component.sass'
})
export class GroupesLogiquesAjoutComponent implements OnInit {
  constructor( private groupeLogique: GroupeLogiqueService, private route: ActivatedRoute ){}
  
  listeGroupesLogiques: any
  listeGroupesLogiquesExiste: any

  ngOnInit(): void {
	  this.listeGroupesLogiques = this.route.snapshot.data['listeGroupesLogiques']['rows']

	  this.listeGroupesLogiquesExiste = this.listeGroupesLogiques.length > 0 ? true : false 

	  console.dir( this.route.snapshot )
  }

  groupeLogiqueAjoutForm = new FormGroup({
	label : new FormControl( "", [
       		Validators.required,
       		Validators.minLength(5 )
	]),
	note: new FormControl( "", []),
	fk_appartient_a: new FormControl( "", [])
})

  submitGroupeLogiqueAjoutForm(){
    console.log( 'SUBMIT GROUPE LOGIQUE AJOUT FORM' )

    let formData = this.groupeLogiqueAjoutForm 

    console.dir( formData.value )

    this.groupeLogique.ajouterGroupeLogique( formData.value ).subscribe(
	    ( response: any ) => {
		    console.log( response )
	    }, 
	    ( error: any ) => {
		    console.log( 'ERROR : ' + error )
	    }
    )
  }
}
