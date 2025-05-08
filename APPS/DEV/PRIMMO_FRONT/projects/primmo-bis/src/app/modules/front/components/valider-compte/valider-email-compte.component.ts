import { Component, OnInit } from '@angular/core';
import { Router, ActivatedRoute, ParamMap } from '@angular/router';

@Component({
  selector: 'valider-email-compte',
  templateUrl: './valider-email-compte.component.html',
  styleUrl: './valider-email-compte.component.sass'
})
export class ValiderEmailCompteComponent implements OnInit {
	constructor( private route: ActivatedRoute, private router: Router ){ }

	ngOnInit(): any {
		let token = this.route.snapshot.paramMap.get('token_validation_email')
		console.log( "-", token )
	}

}
