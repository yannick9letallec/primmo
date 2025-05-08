import { Injectable } from '@angular/core'
import { HttpClient } from '@angular/common/http'
import { Observable } from 'rxjs'

import { GroupeLogique } from '../domain/groupe_logique'
import { GroupePhysique } from '../domain/groupe_physique'
import { Actif } from '../domain/actif'

let baseURL: URL = new URL( 'http://127.0.0.1:7000/' )

@Injectable({
  providedIn: 'root'
})
export class PatrimoineService {

  constructor( private http: HttpClient ) { }

  /*
   * GORUPES LOGIQUES
   * 
   */
  listerGroupesLogiques(): Observable<GroupeLogique[]> {
	console.log( 'SERVICE PATRIMOINE : lister Groupes Logiques' );

	return this.http.get<GroupeLogique[]>( baseURL + 'groupe-logique/lister' )
  }

  ajouterGroupeLogique( data: any ): Observable<string> {
	console.log( 'SERVICE PATRIMOINE : ajouter Groupe Logique' + data );
  
	return this.http.post( baseURL + 'groupe-logique/ajouter', data, { responseType: 'text' } )
  }

  modifierGroupeLogique( data: GroupeLogique ): Observable<string> {
	console.log( 'SERVICE PATRIMOINE : modifier Groupe Logique' );

	return this.http.post( baseURL + 'groupe-logique/modifier', data, { responseType: 'text' } )
  }

  supprimerGroupeLogique( id: string ): Observable<string> {
	console.log( 'SERVICE PATRIMOINE : supprimer Groupe Logique', id );

	return this.http.post<string>( baseURL + 'groupe-logique/supprimer', id )
  }


  /*
   * GORUPES PHYSIQUES
   * 
   */
  listerTypesGroupePhysique(): Observable<GroupePhysique[]> {
	  console.log( 'SERVICE PATRIMOINE : lister Types Groupe Physique' );

	return this.http.get<GroupePhysique[]>( baseURL + 'groupe-physique/lister-types' )
  }

  listerGroupesPhysiques(): Observable<GroupePhysique[]> {
	  console.log( 'SERVICE PATRIMOINE : lister Groupes Physiques' );

	return this.http.get<GroupePhysique[]>( baseURL + 'groupe-physique/lister' )
  }

  ajouterGroupePhysique( data: any ): Observable<string> {
	console.log( 'SERVICE PATRIMOINE : ajouter Groupe Physique' + data );
  
	return this.http.post( baseURL + 'groupe-physique/ajouter', data, { responseType: 'text' } )
  }

  modifierGroupePhysique( data: GroupePhysique ): Observable<string> {
	  console.log( 'SERVICE PATRIMOINE : modifier Groupe Physique' );

	return this.http.post( baseURL + 'groupe-physique/modifier', data, { responseType: 'text' } )
  }

  supprimerGroupePhysique( id: string ): Observable<string> {
	console.log( 'SERVICE PATRIMOINE : supprimer Groupe Physique', id );

	return this.http.post<string>( baseURL + 'groupe-physique/supprimer', id )
  }

  /*
   * ACTIFS
   *
   */
  listerActif(): Observable<Actif[]> {
	  console.log( 'SERVICE PATRIMOINE : lister Actifs' );

	return this.http.get<Actif[]>( baseURL + 'actif/lister' )
  }

  listerActifDisponible(): Observable<any> {
	  console.log( 'SERVICE PATRIMOINE : lister Actifs Disponibles' );

	return this.http.get<any[]>( baseURL + 'actif/lister-disponible' )
  }

  listerActifCible(): Observable<any> {
	  console.log( 'SERVICE PATRIMOINE : lister Actifs Cibles' );

	return this.http.get<any[]>( baseURL + 'actif/lister-cible' )
  }

  listerTypesActif(): Observable<any[]> {
	console.log( 'SERVICE PATRIMOINE : lister TYpes Actif' );

	return this.http.get<any[]>( baseURL + 'actif/lister-types' )
  }

  ajouterActif( data: any ): Observable<string> {
	console.log( 'SERVICE PATRIMOINE : ajouter Actif ' + data );
  
	return this.http.post( baseURL + 'actif/ajouter', data, { responseType: 'text' } )
  }

  modifierActif( data: Actif ): Observable<string> {
	  console.log( 'SERVICE PATRIMOINE : modifier Actif' );

	return this.http.post( baseURL + 'actif/modifier', data, { responseType: 'text' } )
  }

  supprimerActif( id: string ): Observable<string> {
	console.log( 'SERVICE PATRIMOINE : supprimer Actif', id );

	return this.http.post<string>( baseURL + 'actif/supprimer', id )
  }

  /*
   * TYPES EXPLOITATION
   *
   */
  listerTypesDetention(): Observable<any[]> {
	console.log( 'SERVICE PATRIMOINE : lister Types Détention' );

	return this.http.get<any[]>( baseURL + 'lister-types-detention' )
  }

  /*
   * TYPES EXPLOITATION
   *
   */
  listerTypesExploitation(): Observable<any[]> {
	console.log( 'SERVICE PATRIMOINE : lister TYpes Exploitation' );

	return this.http.get<any[]>( baseURL + 'lister-types-exploitation' )
  }
}
