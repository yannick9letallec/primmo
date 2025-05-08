import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams  } from '@angular/common/http'
import { Observable } from 'rxjs'

import { Document } from '../domain/document'

let baseURL: URL = new URL( 'http://127.0.0.1:7000/' )

@Injectable({
  providedIn: 'root'
})
export class DocumentService {

  constructor( private http: HttpClient ) { }

  listerTypesDocument( domaine: number | 'null' = 'null' ): Observable<Document[]> {
	console.log( 'SERVICE DOCUMENT : lister types document pour le domaine : ' + domaine );

	const params = new HttpParams()
		.set( 'domaine', domaine )

	return this.http.get<Document[]>( baseURL + 'document/lister-types', { params })
  }
}
