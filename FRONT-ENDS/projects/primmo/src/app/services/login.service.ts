import { Injectable } from '@angular/core';

@Injectable({
  providedIn: 'root'
})
export class LoginService {

  constructor() { }

  verifyLoginCredentials( val: string ){
	let someVar = 'someValue'

	console.log (" VERIFYING CREDENTIALS" )
	if( 1 === 1 ){
		someVar = "OK"
	} else {
		someVar = "KO"
	}
	console.log( someVar + val )
  }
}
