import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ReactiveFormsModule } from '@angular/forms'

import { PatrimoineComponent } from './components/patrimoine.component';
import { PatrimoineRoutingModule } from './patrimoine-routing.module';

import { GroupesLogiquesComponent } from './components/groupes-logiques/groupes-logiques.component';
import { GroupesLogiquesListComponent } from './components/groupes-logiques-list/groupes-logiques-list.component';
import { GroupesLogiquesAjoutComponent } from './components/groupes-logiques-ajout/groupes-logiques-ajout.component';

import { ButtonModule } from 'primeng/button';
import { DialogModule } from 'primeng/dialog';
import { InputTextModule } from 'primeng/inputtext';
import { PasswordModule } from 'primeng/password';
import { PanelMenuModule } from 'primeng/panelmenu';
import { InputSwitchModule } from 'primeng/inputswitch';
import { InputTextareaModule } from 'primeng/inputtextarea'
import { ListboxModule } from 'primeng/listbox';
import { TableModule } from 'primeng/table';
import { DropdownModule } from 'primeng/dropdown';
import { ChipsModule } from 'primeng/chips';
import { CalendarModule } from 'primeng/calendar';

import { ActifsComponent } from './components/actifs/actifs.component';
import { ActifsAjoutComponent } from './components/actifs-ajout/actifs-ajout.component';
import { TypeActifComponent } from './components/type-actif/type-actif.component';
import { TypeActifAjoutComponent } from './components/type-actif-ajout/type-actif-ajout.component';

import { GroupesPhysiquesComponent } from './components/groupes-physiques/groupes-physiques.component';
import { GroupesPhysiquesAjoutComponent } from './components/groupes-physiques-ajout/groupes-physiques-ajout.component'
import { PatrimoineService } from '../../services/patrimoine.service'




@NgModule({
  declarations: [
    PatrimoineComponent,
    GroupesLogiquesComponent,
    ActifsComponent,
    GroupesLogiquesListComponent,
    GroupesLogiquesAjoutComponent,
    TypeActifComponent,
    TypeActifAjoutComponent,
    GroupesPhysiquesComponent,
    GroupesPhysiquesAjoutComponent,
    ActifsAjoutComponent
  ],
  imports: [
    CommonModule,
    ReactiveFormsModule,
    PatrimoineRoutingModule,
    ButtonModule,
    DialogModule,
    InputTextModule,
    PasswordModule,
    PanelMenuModule,
    InputSwitchModule,
    InputTextareaModule,
    ListboxModule, 
    TableModule,
    DropdownModule,
    ChipsModule,
    CalendarModule
  ],
  exports: [

  ],
  providers: [
  	PatrimoineService 
  ]
})
export class PatrimoineModule { }
