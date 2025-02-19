import { NgModule } from "@angular/core"
import { CommonModule } from '@angular/common';

import { ReactiveFormsModule } from '@angular/forms'
import { RouterModule, Routes } from '@angular/router'

import { TableModule } from 'primeng/table';
import { DropdownModule } from 'primeng/dropdown';
import { InputTextareaModule } from 'primeng/inputtextarea';
import { CalendarModule } from 'primeng/calendar';
import { InputSwitchModule } from 'primeng/inputswitch';
import { FileUploadModule } from 'primeng/fileupload';
import { CascadeSelectModule } from 'primeng/cascadeselect';

import { LocatairesComponent } from './components/locataires.component'

import { LocataireRoutingModule } from './locataire-routing.module';
import { LocatairesAjoutComponent } from './components/locataires-ajout/locataires-ajout.component';

// module dependant
import { DocumentModule } from '../document/document.module';

@NgModule({
    declarations: [
    	LocatairesAjoutComponent,
	LocatairesComponent 
  ],
    imports: [
	CommonModule,
	ReactiveFormsModule,
	DropdownModule,	    
	InputTextareaModule ,
	CalendarModule,
	InputSwitchModule,
	FileUploadModule,
	LocataireRoutingModule,
	DocumentModule,
	TableModule,
	CascadeSelectModule 
    ],
    exports: []
})
export class LocataireModule {}
