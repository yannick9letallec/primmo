import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders  } from '@angular/common/http'
import { Observable } from 'rxjs'

import { Equipement } from '../domain/equipement'

let baseURL: URL = new URL( 'http://127.0.0.1:7000/' )

@Injectable({
  providedIn: 'root'
})
export class EquipementService {

  constructor( private http: HttpClient ) { }

  listerEquipements(): Observable<Equipement[]> {
	  console.log( 'SERVICE EQUIPEMENT : lister Equipements' );

	return this.http.get<Equipement[]>( baseURL + 'equipement/lister' )
  }

  listerEquipementDetails( data: string ): Observable<Equipement> {
	  console.log( 'SERVICE EQUIPEMENT : lister Equipement Détails', data );

	return this.http.get<Equipement>( baseURL + 'equipement/lister/' + data )
  }

  listerEtatsEquipement(): Observable<any[]> {
	  console.log( 'SERVICE EQUIPEMENT : lister Etats Equipements' );

	return this.http.get<any[]>( baseURL + 'equipement/lister-etats' )
  }

  listerPeriodesEntretientEquipement(): Observable<any[]> {
	  console.log( 'SERVICE EQUIPEMENT : lister Périodes Entretient Equipements' );

	return this.http.get<any[]>( baseURL + 'equipement/lister-periodes-entretient' )
  }

  listerCategoriesEquipement(): Observable<any[]> {
	console.log( 'SERVICE EQUIPEMENT : lister Categories Equipements' );

	return this.http.get<any[]>( baseURL + 'equipement/lister-categories' )
  }

  ajouterEquipement( data: any ): Observable<string> {
	console.log( 'SERVICE EQUIPEMENT : ajouter Equipement' + data );
  
	const headers = new HttpHeaders({ 
		// 'Content-Type': 'multipart/form-data; boundary=--PRIMMO-FORM-BOUDARY---',
       		// 'Content-Disposition': 'form-data'
	})	
	return this.http.post( baseURL + 'equipement/ajouter', data, { headers, responseType: 'text' } )
  }

  modifierEquipement( data: Equipement ): Observable<string> {
	  console.log( 'SERVICE EQUIPEMENT : modifier Equipement' );

	return this.http.post( baseURL + 'equipement/modifier', data, { responseType: 'text' } )
  }

  supprimerEquipement( id: string ): Observable<string> {
	console.log( 'SERVICE EQUIPEMENT : supprimer Equipement', id );

	return this.http.post<string>( baseURL + 'equipement/supprimer', id )
  }

}
