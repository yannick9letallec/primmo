 import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { FrontRoutingModule } from './front-routing.module'

import { FooterComponent } from './components/footer/footer.component';
import { HeaderComponent } from './components/header/header.component';
import { MainPageComponent } from './components/main-page/main-page.component';
import  { ContentComponent } from './components/content/content.component';

import { RouterModule } from '@angular/router';
import { LoginModule } from '../login/login.module';
import { ContactComponent } from './components/contact/contact.component';
import { OffreCommercialeComponent } from './components/offre-commerciale/offre-commerciale.component';


@NgModule({
  declarations: [
    FooterComponent,
    HeaderComponent,
    MainPageComponent,
    ContentComponent,
    ContactComponent,
    OffreCommercialeComponent,
  ],
  imports: [
    CommonModule,
    RouterModule,
    LoginModule,
    FrontRoutingModule
  ],
  exports: [
    FrontRoutingModule,
    FooterComponent,
    HeaderComponent
  ]
})
export class FrontModule { }
