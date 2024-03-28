import { Component } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'

@Component({
  selector: 'groupes-logiques-ajout',
  templateUrl: './groupes-logiques-ajout.component.html',
  styleUrl: './groupes-logiques-ajout.component.sass'
})
export class GroupesLogiquesAjoutComponent {
  // constructor(){}
  

  // call from DB
  groupesExistants = [
   "montlouis",
   "saint gaultier",
   "thouars" 
  ]

  groupeLogiqueAjoutForm = new FormGroup({
		nomDuGroupe: new FormControl( "", [ ]),
		estLogique: new FormControl( "",[ ]),
    commentaire: new FormControl( "", []),
    estSousGroupe: new FormControl( false, []),
    groupeParent: new FormControl( "", [])
	})

  estSousGroupeBascule(){
    console.log( 'EST SOUS GROUPE BASCULE' )
   console.log( this.groupeLogiqueAjoutForm.value.estSousGroupe )
  }
  submitGroupeLogiqueAjoutForm(){
    console.log( 'SUBMIT GROUPE LOGIQUE AJOUT FORM' )

    console.dir( this.groupeLogiqueAjoutForm )
  }
}
