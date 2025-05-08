import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { EspaceLocataireComponent } from './espace-locataire.component';

const routes: Routes = [{ path: '', component: EspaceLocataireComponent }];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class EspaceLocataireRoutingModule { }
