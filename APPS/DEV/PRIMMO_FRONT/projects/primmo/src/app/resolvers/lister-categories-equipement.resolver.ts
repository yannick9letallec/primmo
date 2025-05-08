import { Injectable } from '@angular/core';
import { Router, Resolve, RouterStateSnapshot, ActivatedRouteSnapshot } from '@angular/router';
import { Observable, of } from 'rxjs';

import { EquipementService } from '../services/equipement.service';

@Injectable({
  providedIn: 'root'
})
export class ListerCategoriesEquipementResolver implements Resolve<boolean> {
	constructor(private equipementService: EquipementService ){}

	resolve(): Observable<any> {
		return this.equipementService.listerCategoriesEquipement();
	}
}
