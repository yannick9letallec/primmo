import { Injectable } from '@angular/core';
import { Router, Resolve, RouterStateSnapshot, ActivatedRouteSnapshot } from '@angular/router';
import { Observable, of } from 'rxjs';

import { LocataireService } from '../services/locataire.service';

@Injectable({
  providedIn: 'root'
})
export class ListerLocatairesResolver implements Resolve<boolean> {
	constructor(private locataireService: LocataireService ){}

	resolve(): Observable<any> {
		return this.locataireService.listerLocataires();
	}
}
