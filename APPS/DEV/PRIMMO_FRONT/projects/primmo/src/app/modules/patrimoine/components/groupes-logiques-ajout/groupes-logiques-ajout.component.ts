import { Component, OnInit } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'
import { ActivatedRoute } from '@angular/router';

import { GroupeLogique } from '../../../../domain/groupe_logique'
import { PatrimoineService } from '../../../../services/patrimoine.service'


@Component({
  selector: 'groupes-logiques-ajout',
  templateUrl: './groupes-logiques-ajout.component.html',
  styleUrl: './groupes-logiques-ajout.component.sass'
})
export class GroupesLogiquesAjoutComponent implements OnInit {
  constructor( private patrimoineService: PatrimoineService, private route: ActivatedRoute ){}
  
  listeGroupesLogiques: GroupeLogique[] = []
  listeGroupesLogiquesExiste: any

  ngOnInit(): void {
	  this.listeGroupesLogiques = this.route.snapshot.data['listeGroupesLogiques']['rows'] || []

	  this.listeGroupesLogiquesExiste = this.listeGroupesLogiques.length > 0 ? true : false 

	  console.log( 'OnInit : GroupesLogiques' )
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

    let nouveauGroupeLogique: GroupeLogique = formData.value as GroupeLogique

    if( nouveauGroupeLogique.fk_appartient_a != "" ){
	    nouveauGroupeLogique.fk_appartient_a = nouveauGroupeLogique.fk_appartient_a.id_groupe_logique
    }
    
    console.dir( nouveauGroupeLogique )

    this.patrimoineService.ajouterGroupeLogique( nouveauGroupeLogique).subscribe(
	    ( response: any ) => {
		    console.log( typeof formData.value )
		    console.log(this.listeGroupesLogiques )

		if( !response.includes( "ERROR" )){
			this.listeGroupesLogiques.push( nouveauGroupeLogique )
			console.log(this.listeGroupesLogiques )
	    	} else {
			console.log( "ERROR : Ajout Groupe Logique" + response )
		}

	    }, 
	    ( error: any ) => {
		    console.log( 'ERROR : ')
		    console.dir (error )
	    }
    )
  }
}
