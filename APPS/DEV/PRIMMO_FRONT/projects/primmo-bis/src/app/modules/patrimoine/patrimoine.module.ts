import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Routes, RouterModule } from '@angular/router';
import { PatrimoineComponent } from './components/patrimoine.component';


const routes: Routes = [
  { path: '', component: PatrimoineComponent }
];

@NgModule({
  declarations: [
    PatrimoineComponent
  ],
  imports: [
    CommonModule,
    RouterModule.forChild(routes)
  ]
})
export class PatrimoineModule { }
