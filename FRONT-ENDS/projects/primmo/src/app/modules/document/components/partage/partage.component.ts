import { Component, Input, Output, EventEmitter, OnInit } from '@angular/core';

@Component({
  selector: 'app-document-partage',
  templateUrl: './partage.component.html',
  styleUrl: './partage.component.sass'
})
export class PartageComponent {
	@Input() domaine: string = ''
	@Output() documentsEmitter = new EventEmitter<any[]>()

	constructor(){}

	ngOnInit(){
		console.log( 'DOCUMENT PARTAGE DEPUIS : ' + this.domaine )
	}

	uploadedFiles: any = ''

	onUpload( e: any ){
		console.log( "ON UPLOAD FUNCTION" )
		console.dir( e )
		console.dir( e.currentFiles )
	}

}
