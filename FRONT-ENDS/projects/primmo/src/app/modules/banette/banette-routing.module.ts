import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { BanetteComponent } from './banette.component';

const routes: Routes = [{ path: '', component: BanetteComponent }];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class BanetteRoutingModule { }
