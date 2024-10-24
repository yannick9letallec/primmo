import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http'
import { Observable } from 'rxjs'

import { Locataire } from '../domain/locataire'

let baseURL: URL = new URL( 'http://127.0.0.1:7000/' )

@Injectable({
  providedIn: 'root'
})
export class LocataireService {

  constructor( private http: HttpClient ) { }

  listerLocataireSituationPro(): Observable<any[]> {
	console.log( 'SERVICE LOCATAIRE : Lister ' );

	return this.http.get<any[]>( baseURL + 'locataire/lister-situation-pro' )
  }

  listerLocataireStatutInterne(): Observable<any[]> {
	console.log( 'SERVICE LOCATAIRE : Lister Statut Interne' );

	return this.http.get<any[]>( baseURL + 'locataire/lister-statut-interne' )
  }
}
