import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { LocatairesComponent } from './components/locataires.component';

const routes: Routes = [{ path: '', component: LocatairesComponent }];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class LocatairesRoutingModule { }
