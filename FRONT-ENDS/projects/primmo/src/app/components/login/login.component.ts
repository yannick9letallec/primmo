import { Component, OnInit } from '@angular/core';
import { FormGroup, FormControl, Validators } from '@angular/forms'

import { LoginService } from '../../services/login.service'

@Component({
  selector: 'app-login',
  templateUrl: './login.component.html',
  styleUrl: './login.component.sass'
})
export class LoginComponent implements OnInit {
	constructor( private loginService: LoginService ){}

	loginForm = new FormGroup({
		log: new FormControl( "", [ ]),
		pwd: new FormControl( "",[ ])
	})

	  submitLoginForm(){
		console.log( "SUBMIT LOGIN FORM" )
		this.loginService.verifyLoginCredentials( " SOME BLAH VAL " )

		console.dir( Object.entries( this.loginForm.value ) )
	  }

	  ngOnInit(){
		console.log( "Welcome to Primmo App" )
	  }
}
