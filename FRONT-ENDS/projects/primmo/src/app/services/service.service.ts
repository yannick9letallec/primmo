import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http'
import { Observable } from 'rxjs'


let baseURL: URL = new URL( 'http://127.0.0.1:7000/' )

@Injectable({
  providedIn: 'root'
})
export class ServiceService {

  constructor( private http: HttpClient ) { }

  validerEmailCompte( uuid: string ): Observable<any>{
	 console.log( 'SERVICE COMMUN : Valider Email Compte' );

	return this.http.post<any>( baseURL + 'validerEmail' , { uuid } )
  }
}
