 import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FooterComponent } from './components/footer/footer.component';
import { HeaderComponent } from './components/header/header.component';
import { MainPageComponent } from './components/main-page/main-page.component';
import  { ContentComponent } from './components/content/content.component';

import { RouterModule } from '@angular/router';
import { LoginModule } from '../login/login.module';


@NgModule({
  declarations: [
    FooterComponent,
    HeaderComponent,
    MainPageComponent,
    ContentComponent,
  ],
  imports: [
    CommonModule,
    RouterModule,
    LoginModule
  ],
  exports: [
    FooterComponent,
    HeaderComponent,
    MainPageComponent,
    
  ]
})
export class FrontModule { }
