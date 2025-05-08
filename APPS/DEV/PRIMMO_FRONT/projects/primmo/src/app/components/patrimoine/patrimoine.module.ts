import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { BiensModule } from '../biens/biens.module';
import { PatrimoineHomePageComponent } from './patrimoineHomePage/patrimoine-home-page/patrimoine-home-page.component';
import { PatrimoineGroupesLogiquesComponent } from './patrimoine-groupes-logiques/patrimoine-groupes-logiques.component';
import { PatrimoineProprieteesComponent } from './patrimoine-proprietees/patrimoine-proprietees.component';
import { PatrimoineGroupeLogiqueListComponent } from './PatrimoineGroupesLogiques/patrimoine-groupe-logique-list/patrimoine-groupe-logique-list.component';
import { ListComponent } from './patrimoine-groupes-logiques/list/list.component';
import { FormComponent } from './patrimoine-groupes-logiques/form/form.component';



@NgModule({
  declarations: [
    PatrimoineHomePageComponent,
    PatrimoineGroupesLogiquesComponent,
    PatrimoineProprieteesComponent,
    PatrimoineGroupeLogiqueListComponent,
    ListComponent,
    FormComponent
  ],
  imports: [
    CommonModule,
    BiensModule
  ]
})
export class PatrimoineModule { }
