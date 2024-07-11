import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ReactiveFormsModule } from '@angular/forms'

import { PatrimoineComponent } from './components/patrimoine.component';
import { GroupesLogiquesComponent } from './components/groupes-logiques/groupes-logiques.component';
import { ProprieteesComponent } from './components/proprietees/proprietees.component';
import { PatrimoineRoutingModule } from './patrimoine-routing.module';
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
import { ProprieteesAjoutComponent } from './components/proprietees-ajout/proprietees-ajout.component';
import { TypeActifComponent } from './components/type-actif/type-actif.component';
import { TypeActifAjoutComponent } from './components/type-actif-ajout/type-actif-ajout.component';
import { GroupesPhysiquesComponent } from './components/groupes-physiques/groupes-physiques.component';
import { GroupePhysiqueAjoutComponent } from './components/groupe-physique-ajout/groupe-physique-ajout.component'
import { GroupeLogiqueService } from '../../services/groupe-logique.service'


@NgModule({
  declarations: [
    PatrimoineComponent,
    GroupesLogiquesComponent,
    ProprieteesComponent,
    GroupesLogiquesListComponent,
    GroupesLogiquesAjoutComponent,
    ProprieteesAjoutComponent,
    TypeActifComponent,
    TypeActifAjoutComponent,
    GroupesPhysiquesComponent,
    GroupePhysiqueAjoutComponent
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
    ListboxModule
  ],
  exports: [

  ],
  providers: [
  	GroupeLogiqueService 
  ]
})
export class PatrimoineModule { }
