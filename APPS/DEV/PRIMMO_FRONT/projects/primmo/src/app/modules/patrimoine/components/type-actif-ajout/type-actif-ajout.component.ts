import { Component } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'

@Component({
  selector: 'app-type-actif-ajout',
  templateUrl: './type-actif-ajout.component.html',
  styleUrl: './type-actif-ajout.component.sass'
})
export class TypeActifAjoutComponent {

  typeActifAjoutForm = new FormGroup({

  })
  
  submitTypeActifAjoutForm(){
    console.log( "SUBMIT AJOUTER TYPE ACTIF FORM" )
  }
}
