import { Component, OnInit } from '@angular/core'
import { Router} from '@angular/router'
import { FormGroup, FormControl, Validators } from '@angular/forms'

import { LoginService } from '../../services/login.service'

@Component({
  selector: 'login',
  templateUrl: './login.component.html',
  styleUrl: './login.component.sass'
})
export class LoginComponent implements OnInit {
	visible:boolean = false
	loginState: string = 'initial'
	modalHeader: string = 'Identification :'

	constructor( private loginService: LoginService, private router: Router ){}

	loginForm = new FormGroup({
		log: new FormControl( "", [ ]),
		pwd: new FormControl( "",[ ])
	})

	createAccountForm = new FormGroup({
		email: new FormControl( "", [ ]),
		pwd: new FormControl( "",[ ]),
		pwd_confirm: new FormControl( "",[ ])
	})

	forgotPasswordForm = new FormGroup({
		email: new FormControl( "", [ ] )
	})

	submitLoginForm(){
		console.log( "SUBMIT LOGIN FORM" )
		
		this.loginService.verifyLoginCredentials(   this.loginForm.value ).subscribe(
		    ( response: any ) => {
			    console.log( response )

			    if( response != null && response != undefined ){
				    // Stockage des information USER & SESSION
				window.localStorage.setItem( 'user', JSON.stringify( response ))

				    // accès au backoffice
				this.router.navigate( [ '/backoffice' ] )
					.then( nav => {
						console.log( nav )
					}, err => {
						console.log( err )
					})
			    }
		    }, 
		    ( error: any ) => {
			    console.log( 'ERROR : ' + error )
		    }
		
		)

		console.dir( Object.entries( this.loginForm.value ) )
		console.dir(  this.loginForm.value ) 
		
	}

	submitForgotPasswordForm(){
		console.log( "SUBMIT FORGOT PASSWORD FORM" )
		this.loginService.verifyLoginCredentials( " BLAH BLAH VAL " )

		console.dir( Object.entries( this.forgotPasswordForm.value ) )
	}
  
	submitCreateAccountForm(){
		console.log( "SUBMIT CREATE ACCOUNT FORM" )
		this.loginService.verifyLoginCredentials( " SOME BLAH VAL " )

		console.dir( Object.entries( this.createAccountForm.value ) )
	}

	showLoginDialog(){
		this.visible = !this.visible
		console.log( "--**-" + this.visible + this.loginState )

	}

	displayForgotPassword(){
		console.log( " DISPLAY FORGOT PASSWORD !" )
		this.loginState = 'forgotPassword'
		this.modalHeader = 'Mot de passe oublié :'
	}

	displayLoginForm(){
		console.log( " DISPLAY LOGINFORM !" )
		this.loginState = 'initial'
		this.modalHeader = 'Identification :'
	}

	displayCreateAccount(){
		console.log( " DISPLAY LOGINFORM !" )
		this.loginState = 'createAccount'
		this.modalHeader = 'Création de compte :'

	}

	closeDialog(){
		console.log( "CLOSE DIALOG" )
		this.loginState = 'initial'
		this.modalHeader = 'Identification :'
	}

	ngOnInit(){
		console.log( "Welcome to Primmo App" )
	}
}
