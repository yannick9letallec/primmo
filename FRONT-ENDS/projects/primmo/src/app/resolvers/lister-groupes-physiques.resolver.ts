import { Injectable } from '@angular/core';
import { Router, Resolve, RouterStateSnapshot, ActivatedRouteSnapshot } from '@angular/router';
import { Observable } from 'rxjs';

import { PatrimoineService } from '../services/patrimoine.service';

@Injectable({
  providedIn: 'root'
})
export class ListerGroupesPhysiquesResolver implements Resolve<boolean> {
	constructor(private patrimoineService: PatrimoineService ){}

	resolve(): Observable<any> {
		return this.patrimoineService.listerGroupesPhysiques();
	}
}
