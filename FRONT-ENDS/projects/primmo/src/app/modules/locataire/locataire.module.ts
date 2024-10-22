import { NgModule } from "@angular/core"
import { RouterModule, Routes } from '@angular/router'
import { LocatairesComponent } from './components/locataires.component'

import { LocataireRoutingModule } from './locataire-routing.module';
import { LocatairesAjoutComponent } from './components/locataires-ajout/locataires-ajout.component';

@NgModule({
    declarations: [
    LocatairesAjoutComponent
  ],
    imports: [LocataireRoutingModule],
    exports: []
})
export class LocataireModule {}
