import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Routes, RouterModule } from '@angular/router';
import { EspaceLocataireComponent } from './components/espace-locataire.component';


const routes: Routes = [
  { path: '', component: EspaceLocataireComponent }
];

@NgModule({
  declarations: [
    EspaceLocataireComponent
  ],
  imports: [
    CommonModule,
    RouterModule.forChild(routes)
  ]
})
export class EspaceLocataireModule { }
