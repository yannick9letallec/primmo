import { Injectable } from '@angular/core';
import { Router, Resolve, RouterStateSnapshot, ActivatedRouteSnapshot } from '@angular/router';
import { Observable } from 'rxjs';

import { GroupeLogiqueService } from '../services/groupe-logique.service';

@Injectable({
  providedIn: 'root'
})
export class ListerGroupesLogiquesResolver implements Resolve<any> {
	constructor(private gls: GroupeLogiqueService ){}

	resolve(): Observable<any> {
		return this.gls.listerGroupesLogiques();
	}
}
