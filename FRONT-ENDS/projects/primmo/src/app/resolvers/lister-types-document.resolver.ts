import { Injectable } from '@angular/core';
import { Router, Resolve, RouterStateSnapshot, ActivatedRouteSnapshot } from '@angular/router';
import { Observable, of } from 'rxjs';

import { DocumentService } from '../services/document.service'

@Injectable({
  providedIn: 'root'
})
export class ListerTypesDocumentResolver implements Resolve<boolean> {
  constructor( private documentService: DocumentService ) {}

  resolve(route: ActivatedRouteSnapshot, state: RouterStateSnapshot): Observable<any> {
	 console.log( "route" )
	 console.dir( route )
	 console.log( "state" )
	 console.dir( state  )
	return this.documentService.listerTypesDocument( route.data["domaine"] );
  }
}
