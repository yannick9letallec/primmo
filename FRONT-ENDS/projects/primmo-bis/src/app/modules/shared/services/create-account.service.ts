import { Injectable } from '@angular/core';
import { HttpClient } from  '@angular/common/http';

@Injectable({
  providedIn: 'root'
})
export class CreateAccountService {
  private url =  "createAccount"

  constructor( private http: HttpClient ) { }

  askForAccountCreation( data: any ):any{
  	console.log( "SERVICE ACCOUNT CREATION" )

	return this.http.post( "http://localhost:7000/" + this.url, data )
  }
}
