import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Routes, RouterModule } from '@angular/router';
import { LocatairesComponent } from './components/locataires.component';


const routes: Routes = [
  { path: '', component: LocatairesComponent }
];

@NgModule({
  declarations: [
    LocatairesComponent
  ],
  imports: [
    CommonModule,
    RouterModule.forChild(routes)
  ]
})
export class LocatairesModule { }
