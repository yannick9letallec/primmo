import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { FileUploadModule } from 'primeng/fileupload';

import { DocumentRoutingModule } from './document-routing.module';
import { PrincipalComponent } from './components/principal/principal.component';
import { PartageComponent } from './components/partage/partage.component';


@NgModule({
  declarations: [
    PrincipalComponent,
    PartageComponent
  ],
  imports: [
    CommonModule,
    DocumentRoutingModule,
    FileUploadModule
  ],
  exports: [
    PrincipalComponent,
    PartageComponent
  ]
})
export class DocumentModule { }
