import { Component, OnInit } from '@angular/core';
import { ActivatedRoute } from '@angular/router'

import { ServiceService } from '../../services/service.service';

@Component({
  selector: 'app-validation-email',
  templateUrl: './validation-email.component.html',
  styleUrl: './validation-email.component.sass'
})
export class ValidationEmailComponent {
	email_uuid: any = ''

	constructor( private activatedRoute: ActivatedRoute, private service: ServiceService ){}

	ngOnInit(){
		console.dir( this.activatedRoute )

		this.email_uuid = this.activatedRoute.snapshot.params['email_uuid' ]

		this.service.validerEmailCompte( this.email_uuid ).subscribe ( ( data ) => {
			console.log( 'data' )
		})
	}
}
