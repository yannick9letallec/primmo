import { Component, Input, Output, EventEmitter } from '@angular/core';

@Component({
  selector: 'app-document-partage',
  templateUrl: './partage.component.html',
  styleUrl: './partage.component.sass'
})
export class PartageComponent {
	@Output() documentsEmitter = new EventEmitter<File[]>()

	constructor(){}

	uploadedFiles: any = ''

	onSelect( e: any ){
		console.log( "DOCUMENTS : " )
		console.dir( e.currentFiles )
		this.documentsEmitter.emit( e.currentFiles )
	}

	onUpload( e: any ){
		console.log( "ON UPLOAD FUNCTION" )
		console.dir( e )
		console.dir( e.currentFiles )
	}

}
