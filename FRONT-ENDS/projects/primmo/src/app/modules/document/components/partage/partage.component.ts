import { Component, Input, Output, EventEmitter } from '@angular/core';

@Component({
  selector: 'app-document-partage',
  templateUrl: './partage.component.html',
  styleUrl: './partage.component.sass'
})
export class PartageComponent {
	@Output() documentsEmitter = new EventEmitter<File[]>()
	@Output() typeDocumentEmitter = new EventEmitter<any>()
	@Input() listeTypesDocument: any = []

	constructor(){}

	uploadedFiles: any = ''
	associerTypesDocument: any

	onFileSelect( e: any ){
		console.log( "DOCUMENTS : " )
		console.dir( e.currentFiles )
		console.dir( this.listeTypesDocument )

		// on associe a chaque File le plus petit id de type document
		// !! cette valeur sera supprimée lors de l'envoi via FormData
		e.currentFiles.forEach( ( file: any, a: any ) => {
			this.associerTypeDocument( this.listeTypesDocument[0].id_type_document, file )
		})

		console.dir( this.listeTypesDocument )
		this.documentsEmitter.emit( e.currentFiles )
	}

	onUpload( e: any ){
		console.log( "ON UPLOAD FUNCTION" )
		console.dir( e )
		console.dir( e.currentFiles )
	}

        remove(event: Event, index: number) {
	        // this.onRemove.emit({ originalEvent: event, file: this.files[index] });
	        // this.files.splice(index, 1);
	        // this.checkFileLimit(this.files);
	}

	associerTypeDocument( id_type_document: any, file: any ): void {
		console.log( "Associer Type Document : ", this, id_type_document, file )

		const d = {
			id_type_document: id_type_document,
			document_name: file.name.replace( / /g, '_' )
		}

		console.log( "Associer Type Document #2: ", this, id_type_document, file, d )
		this.typeDocumentEmitter.emit( d )
	}
}
