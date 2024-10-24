import { NgModule } from "@angular/core"
import { ReactiveFormsModule } from '@angular/forms'
import { RouterModule, Routes } from '@angular/router'

import { DropdownModule } from 'primeng/dropdown';
import { InputTextareaModule } from 'primeng/inputtextarea';
import { CalendarModule } from 'primeng/calendar';
import { InputSwitchModule } from 'primeng/inputswitch';
import { FileUploadModule } from 'primeng/fileupload';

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
	ReactiveFormsModule,
	DropdownModule,	    
	InputTextareaModule ,
	CalendarModule,
	InputSwitchModule,
	FileUploadModule,
	DocumentModule, 
	LocataireRoutingModule
    ],
    exports: []
})
export class LocataireModule {}
