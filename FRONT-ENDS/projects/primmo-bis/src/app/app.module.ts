import { NgModule, OnInit } from '@angular/core';
import { ReactiveFormsModule } from '@angular/forms'
import { BrowserModule, provideClientHydration } from '@angular/platform-browser';
import { BrowserAnimationsModule } from '@angular/platform-browser/animations'

import { AppRoutingModule } from './app-routing.module';

import { FrontModule } from './modules/front/front.module';
import { LoginModule } from './modules/login/login.module';
import { SharedModule } from './modules/shared/shared.module';

import { AppComponent } from './app.component';

import { ButtonModule } from 'primeng/button'
import { DialogModule } from 'primeng/dialog'
import { InputTextModule } from 'primeng/inputtext'
import { PasswordModule } from 'primeng/password'
import { PanelMenuModule } from 'primeng/panelmenu'

import { LoginService } from './modules/shared/services/login.service';

@NgModule({
  declarations: [
    AppComponent,
  ],
  imports: [
    BrowserModule,
    AppRoutingModule,
    ReactiveFormsModule,
    BrowserAnimationsModule,
    FrontModule,
    LoginModule,
    SharedModule,
    ButtonModule,
    DialogModule,
    InputTextModule,
    PasswordModule,
    PanelMenuModule
  ],
  exports: [
    LoginModule,
    ButtonModule,
    DialogModule,
    InputTextModule,
    PasswordModule,
    PanelMenuModule
  ],
  providers: [
    provideClientHydration(),
    LoginService
  ],
  bootstrap: [AppComponent]
})
export class AppModule implements OnInit { 
  constructor ( ){
    
  }

  ngOnInit(): void {}
  
}
