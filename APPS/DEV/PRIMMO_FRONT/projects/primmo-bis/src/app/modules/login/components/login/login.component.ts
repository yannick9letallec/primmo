import { Component, OnInit, ViewEncapsulation } from '@angular/core'
import { Router} from '@angular/router'
import { FormGroup, FormControl, Validators, ValidatorFn, ValidationErrors,AbstractControl, AbstractControlOptions } from '@angular/forms'

import { LoginService } from '../../../shared/services/login.service'
import { CreateAccountService }  from '../../../shared/services/create-account.service'

@Component({
  selector: 'login',
  templateUrl: './login.component.html',
  styleUrl: './login.component.sass',
  encapsulation: ViewEncapsulation.None
})
export class LoginComponent implements OnInit {
	visible:boolean = false
	loginState: string = 'initial'
	modalHeader: string = 'Identification :'

	constructor( private loginService: LoginService, private createAccountService : CreateAccountService, private router: Router ){}
 
	
	loginForm = new FormGroup({
		log: new FormControl( "", [ ]),
		pwd: new FormControl( "",[ ])
	})

	createAccountForm = new FormGroup({
		email: new FormControl( null, [ Validators.required, Validators.email ]),
		pwd: new FormControl( null, [ Validators.required, Validators.minLength(14), passwordStrengthCharacters ]),
		pwd_confirm: new FormControl( null, [ Validators.required, Validators.minLength(14) ])
		}, 
		{ validators:  validPasswordConfirm() }
	)

	forgotPasswordForm = new FormGroup({
		email: new FormControl( "", [ ] )
	})

	submitLoginForm(){
		console.log( "SUBMIT LOGIN FORM" )
		this.loginService.verifyLoginCredentials( " SOME BLAH VAL " )

		console.dir( Object.entries( this.loginForm.value ) )
		this.router.navigate( [ '/backoffice' ] )
			.then( nav => {
				console.log( nav )
			}, err => {
				console.log( err )
			})
	}

	submitForgotPasswordForm(){
		console.log( "SUBMIT FORGOT PASSWORD FORM" )
		this.loginService.verifyLoginCredentials( " BLAH BLAH VAL " )

		console.dir( Object.entries( this.forgotPasswordForm.value ) )
	}
  
	submitCreateAccountForm(){
		console.log( "SUBMIT CREATE ACCOUNT FORM" )
		// 1 - call API to check no email adress is already associated with a user / account (  ? )
		// 	NO : display message as email already in use
		//		YES : continue procedure

		this.createAccountService.askForAccountCreation( this.createAccountForm.value ).subscribe(
			( response:any ) => { console.log( "RECEIVED DATA" ) },
			( error:any ) => { 
				console.log( "RECEIVED ERROR DATA" ) 
				console.log( error ) 
			},
		)
		console.dir( this.createAccountForm )
		console.log( this.createAccountForm.value )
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

function validPasswordConfirm(): ValidatorFn {
	console.log( "VALID PASSWORD CONFIRM" )

	return ( form: AbstractControl ): ValidationErrors | null => {
		const pwd = form.get( 'pwd' )
		const pwd_confirm = form.get( 'pwd_confirm' )

		// console.log( ">>>>>", pwd?.value, pwd_confirm?.value, form )

		if( pwd?.value === pwd_confirm?.value ){
			console.log( "OK" )
			return null
		} else {
			console.log( "KO" )
			return { 'Mot de Passe KO ' : 'Les mots de passe ne concordent pas.' }
		}
	}

}

function passwordStrengthCharacters( control: AbstractControl ): ValidatorFn {
	console.log( "PASSWORD STRENGTH" )  
	
	const hasUpperCase = new RegExp('[A-Z]').test( control.value )
	const hasLowerCase = new RegExp('[a-z]').test( control.value )
	const hasNumeric = new RegExp('[0-9]').test( control.value )
	const hasSpecialChar = new RegExp('[&@+*!_-]').test( control.value )

	console.log( hasUpperCase, hasLowerCase, hasNumeric, hasSpecialChar )
	
	return ( control: AbstractControl ): ValidationErrors | null => {
		console.log( ">>>>>" )
		console.dir( control )
		if( hasUpperCase && hasLowerCase && hasNumeric && hasSpecialChar ){
			return null
		} else {
			return {
				'Mot de Passe KO ' : 'Le mot de passe doit contenir des lettres minuscules, majuscules, des chiffres et un des caractères spéciaux suivant ( *_-&+\). '
			}
		}
	}
}
