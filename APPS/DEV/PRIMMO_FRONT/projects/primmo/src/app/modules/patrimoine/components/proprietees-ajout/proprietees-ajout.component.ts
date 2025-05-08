import { Component } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'

@Component({
  selector: 'app-proprietees-ajout',
  templateUrl: './proprietees-ajout.component.html',
  styleUrl: './proprietees-ajout.component.sass'
})
export class ProprieteesAjoutComponent {
  proprieteAjoutForm = new FormGroup({

  })


  submitProprieteesAjoutForm(){
    console.log( "SUBMIT PROPRIETE AJOUT FORM")
  }
}
