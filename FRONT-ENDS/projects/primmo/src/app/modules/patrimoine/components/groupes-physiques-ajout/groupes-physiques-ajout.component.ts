import { Component, OnInit } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'
import { ActivatedRoute } from '@angular/router';

import { DropdownModule } from 'primeng/dropdown';

import { GroupePhysique } from '../../../../domain/groupe_physique'
import { GroupeLogique } from '../../../../domain/groupe_logique'
import { Actif } from '../../../../domain/actif'
import { PatrimoineService } from '../../../../services/patrimoine.service'


@Component({
  selector: 'groupes-physiques-ajout',
  templateUrl: './groupes-physiques-ajout.component.html',
  styleUrl: './groupes-physiques-ajout.component.sass'
})
export class GroupesPhysiquesAjoutComponent implements OnInit {
  constructor( private patrimoineService: PatrimoineService, private route: ActivatedRoute ){}
  
  listeGroupesPhysiques: GroupePhysique[] = []
  listeTypesGroupePhysique: any
  listeGroupesPhysiquesExiste: any

  listeGroupesLogiques: GroupePhysique[] = []
  listeGroupesLogiquesExiste: any

  listeActifs: Actif[] = []
  listeActifsExiste: any

  ngOnInit(): void {
	  this.listeTypesGroupePhysique = this.route.snapshot.data['listeTypesGroupePhysique']['rows'] || []
	  this.listeGroupesPhysiques = this.route.snapshot.data['listeGroupesPhysiques']['rows'] || []
	  this.listeGroupesPhysiquesExiste = this.listeGroupesPhysiques.length > 0 ? true : false 

	  this.listeGroupesLogiques = this.route.snapshot.data['listeGroupesLogiques']['rows'] || []
	  this.listeGroupesLogiquesExiste = this.listeGroupesLogiques.length > 0 ? true : false 

	  this.listeActifs = this.route.snapshot.data['listeActif']['rows'] || []
	  this.listeActifsExiste = this.listeActifs.length > 0 ? true : false 

	  console.log( 'OnInit : GroupesPhysiques' )
	  console.dir( this.route.snapshot )
	  console.log( 'OnInit : ListeTypesGroupePhysique' )
	  console.dir( this.listeTypesGroupePhysique )
  }

  groupePhysiqueAjoutForm = new FormGroup({
	label : new FormControl( "", [
       		Validators.required,
       		Validators.minLength(5 )
	]),
	note: new FormControl( "", []),
	type: new FormControl( "", []),
	fk_appartient_a: new FormControl( "", [])
})

  submitGroupePhysiqueAjoutForm(){
    console.log( 'SUBMIT GROUPE LOGIQUE AJOUT FORM' )

    let formData = this.groupePhysiqueAjoutForm 

    let nouveauGroupePhysique: GroupePhysique = formData.value as GroupePhysique

    if( nouveauGroupePhysique.fk_appartient_a != "" ){
	    nouveauGroupePhysique.fk_appartient_a = nouveauGroupePhysique.fk_appartient_a.id_groupe_physique
    }
    
    console.dir( nouveauGroupePhysique )

    this.patrimoineService.ajouterGroupePhysique( nouveauGroupePhysique).subscribe(
	    ( response: any ) => {
		    console.log( typeof formData.value )
		    console.log(this.listeGroupesPhysiques )

		if( !response.includes( "ERROR" )){
			this.listeGroupesPhysiques.push( nouveauGroupePhysique )
			console.log(this.listeGroupesPhysiques )
	    	} else {
			console.log( "ERROR : Ajout Groupe Physique" + response )
		}

	    }, 
	    ( error: any ) => {
		    console.log( 'ERROR : ')
		    console.dir (error )
	    }
    )
  }
}
