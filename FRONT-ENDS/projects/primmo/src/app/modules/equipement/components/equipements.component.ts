import { Component, OnInit } from '@angular/core';

import { ActivatedRoute } from '@angular/router';
import { EquipementService } from '../../../services/equipement.service'
import { Equipement } from '../../../domain/equipement'

@Component({
  selector: 'app-equipements',
  templateUrl: './equipements.component.html',
  styleUrl: './equipements.component.sass'
})
export class EquipementsComponent {
	equipements!: Equipement[]

	constructor( private equipementService: EquipementService, private route: ActivatedRoute ){}

	ngOnInit(){
		  console.log( 'OnInit : Actif Component' )
		  console.dir( this.route.snapshot )

		  this.equipements= this.route.snapshot.data['listeEquipements']['rows']
	}
}
