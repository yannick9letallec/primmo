import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { EspaceLocataireRoutingModule } from './espace-locataire-routing.module';
import { EspaceLocataireComponent } from './espace-locataire.component';


@NgModule({
  declarations: [
    EspaceLocataireComponent
  ],
  imports: [
    CommonModule,
    EspaceLocataireRoutingModule
  ]
})
export class EspaceLocataireModule { }
