import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Routes, RouterModule } from '@angular/router';
import { MaterielsComponent } from './components/materiels.component';


const routes: Routes = [
  { path: '', component: MaterielsComponent }
];

@NgModule({
  declarations: [
    MaterielsComponent
  ],
  imports: [
    CommonModule,
    RouterModule.forChild(routes)
  ]
})
export class MaterielsModule { }
