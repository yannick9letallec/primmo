import { Injectable } from '@angular/core'
import { HttpClient } from '@angular/common/http'
import { Observable } from 'rxjs'

@Injectable({
  providedIn: 'root'
})
export class GroupeLogiqueService {

  constructor( private http: HttpClient ) { }

  ajouterGroupeLogique( data: any ): Observable<any> {
	console.log( 'Function : ajouter Groupe Logique' + JSON.stringify( data ));
  
	return this.http.post<any>( 'http://127.0.0.1:7000/groupe-logique/ajouter', data )
  }

  modifierGroupeLogique(){
	  console.log( 'Function : modifier Groupe Logique' );
  }

  supprimerGroupeLogique(){
	  console.log( 'Function : supprimer Groupe Logique' );
  }

  listerGroupesLogiques(){
	  console.log( 'Function : lister Groupes Logiques' );

	return this.http.get<any>( 'http://127.0.0.1:7000/groupe-logique/lister' )
  }
}
