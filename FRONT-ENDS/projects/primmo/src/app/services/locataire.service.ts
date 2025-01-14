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

  listerLocataires(): Observable<Locataire[]> {
	console.log( 'SERVICE LOCATAIRE : Lister' );

	return this.http.get<any[]>( baseURL + 'locataire/lister' )
  }

  listerLocataireDetails( data: string ): Observable<Locataire[]> {
	console.log( 'SERVICE LOCATAIRE : Lister Détails', data );

	return this.http.get<any[]>( baseURL + 'locataire/lister-details/' + data )
  }

  listerLocataireSituationPro(): Observable<any[]> {
	console.log( 'SERVICE LOCATAIRE : Lister Situation Pro' );

	return this.http.get<any[]>( baseURL + 'locataire/lister-situation-pro' )
  }

  listerLocataireStatutInterne(): Observable<any[]> {
	console.log( 'SERVICE LOCATAIRE : Lister Statut Interne' );

	return this.http.get<any[]>( baseURL + 'locataire/lister-statut-interne' )
  }

  ajouterLocataire( data: Locataire ): Observable<string> {
	console.log( 'SERVICE LOCATAIRE : ajouter Locataire' + data );
  
	return this.http.post( baseURL + 'locataire/ajouter', data, { responseType: 'text' } )
  }

  modifierLocataire( data: Locataire ): Observable<string> {
	  console.log( 'SERVICE LOCATAIRE : modifier Locataire' );

	return this.http.post( baseURL + 'locataire/modifier', data, { responseType: 'text' } )
  }

  supprimerLocataire( data: string ): Observable<string> {
	console.log( 'SERVICE LOCATAIRE : supprimer Locataire', data );

	return this.http.post<string>( baseURL + 'locataire/supprimer', data )
  }

}
