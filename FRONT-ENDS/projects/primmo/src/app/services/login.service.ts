import { Injectable } from '@angular/core'
import { HttpClient } from '@angular/common/http'
import { Observable } from 'rxjs'

@Injectable({
  providedIn: 'root'
})
export class LoginService {

  constructor( private http: HttpClient ) { }

  verifyLoginCredentials( data: any ): Observable<any> {
	console.log (" FUNCTION : VERIFIER CREDENTIALS" )
	
	return this.http.post<any>( 'http://127.0.0.1:7000/login', data )
  }
}
