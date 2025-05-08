import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Routes, RouterModule } from '@angular/router';
import { BanetteComponent } from './banette.component';


const routes: Routes = [
  { path: '', component: BanetteComponent }
];

@NgModule({
  declarations: [
    BanetteComponent
  ],
  imports: [
    CommonModule,
    RouterModule.forChild(routes)
  ]
})
export class BanetteModule { }
