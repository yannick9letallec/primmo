import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ReactiveFormsModule } from '@angular/forms'
import { Routes, RouterModule } from '@angular/router';

import { TableModule } from 'primeng/table';
import { InputTextareaModule } from 'primeng/inputtextarea';
import { DropdownModule } from 'primeng/dropdown';
import { CalendarModule } from 'primeng/calendar';
import { InputSwitchModule } from 'primeng/inputswitch';
import { SelectButtonModule } from 'primeng/selectbutton';
import { FileUploadModule } from 'primeng/fileupload';
import { MultiSelectModule } from 'primeng/multiselect';
import { IconFieldModule } from 'primeng/iconfield';
import { InputIconModule } from 'primeng/inputicon';

// Objets connexes
import { EquipementRoutingModule } from './equipement-routing.module';

import { EquipementsComponent } from './components/equipements.component';
import { EquipementsAjoutComponent } from './components/equipements-ajout/equipements-ajout.component';

import { EquipementService } from '../../services/equipement.service'

// module dependant
import { DocumentModule } from '../document/document.module';

@NgModule({
  declarations: [
    EquipementsComponent,
    EquipementsAjoutComponent
  ],
  imports: [
    TableModule,
    CommonModule,
    ReactiveFormsModule, 
    EquipementRoutingModule,
    DropdownModule,
    CalendarModule,
    InputSwitchModule,
    SelectButtonModule,
    FileUploadModule, 
    MultiSelectModule,
    IconFieldModule,
    InputIconModule, 
    DocumentModule 
  ],
  exports: [
  ],
  providers: [
    EquipementService
  ]
})
export class EquipementModule { }
