import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ReactiveFormsModule } from '@angular/forms'
import { Routes, RouterModule } from '@angular/router';

import { DropdownModule } from 'primeng/dropdown';
import { CalendarModule } from 'primeng/calendar';
import { InputSwitchModule } from 'primeng/inputswitch';

import { EquipementRoutingModule } from './equipement-routing.module';

import { EquipementsComponent } from './components/equipements.component';
import { EquipementsAjoutComponent } from './components/equipements-ajout/equipements-ajout.component';

import { EquipementService } from '../../services/equipement.service'


@NgModule({
  declarations: [
    EquipementsComponent,
    EquipementsAjoutComponent
  ],
  imports: [
    CommonModule,
    ReactiveFormsModule, 
    EquipementRoutingModule,
    DropdownModule,
    CalendarModule,
    InputSwitchModule 
  ],
  providers: [
    EquipementService
  ]
})
export class EquipementModule { }
