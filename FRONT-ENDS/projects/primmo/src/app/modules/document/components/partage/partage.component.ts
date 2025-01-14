import { Component, Input, Output, EventEmitter, ViewChild, ContentChild, ContentChildren, ElementRef, TemplateRef } from '@angular/core';
import { FileUploadModule } from 'primeng/fileupload';

@Component({
  selector: 'app-document-partage',
  templateUrl: './partage.component.html',
  styleUrl: './partage.component.sass'
})
export class PartageComponent {
	@ViewChild('documents', { static: false }) fileUpload!: FileUploadModule;

	@Output() documentsEmitter = new EventEmitter<File[]>()
	@Output() typeDocumentEmitter = new EventEmitter<any>()
	@Input() listeTypesDocument: any = []

	constructor(){}

	uploadedFiles!: any 
	associerTypesDocument: any

	onFileSelect( e: any ){
		console.log( "DOCUMENTS : " )
		console.dir( e )
		console.dir( this.listeTypesDocument )

		// on associe a chaque File le plus petit id de type document
		// !! cette valeur sera supprimée lors de l'envoi via FormData
		e.forEach( ( file: any, a: any ) => {
			this.associerTypeDocument( this.listeTypesDocument[0].id_type_document, file )
		})

		console.dir( this.listeTypesDocument )
		console.log( "--", this.fileUpload )

		this.uploadedFiles = e
		this.documentsEmitter.emit( e )
	}

	onUpload( e: any ){
		console.log( "ON UPLOAD FUNCTION" )
		console.dir( e )
		console.dir( e.currentFiles )
	}

        removeDocument( file_to_suppress: any ) {
		console.log( "ON REMOVE DOCUMENT FUNCTION" )
		console.log( typeof this.fileUpload )
		console.dir(this.fileUpload )

		let k = [] 
		k = this.uploadedFiles.filter( ( f: any ) => {
			console.log( f )
			return f.name !== file_to_suppress.name	
		})
		console.dir( k )

		// @ts-ignore
		this.fileUpload._files = k

		this.uploadedFiles = k
		// this.fileUpload._files = k
		this.documentsEmitter.emit( k )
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
