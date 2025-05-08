import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { PatrimoineComponent } from './components/patrimoine.component';

const routes: Routes = [{ path: '', component: PatrimoineComponent }];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class PatrimoineRoutingModule { }
