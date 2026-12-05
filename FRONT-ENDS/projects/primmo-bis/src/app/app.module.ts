import { NgModule, OnInit } from '@angular/core';
import { HttpClientModule } from  '@angular/common/http';
import { ReactiveFormsModule } from '@angular/forms'
import { BrowserModule, provideClientHydration } from '@angular/platform-browser';
import { BrowserAnimationsModule } from '@angular/platform-browser/animations'

import { AppRoutingModule } from './app-routing.module';

import { LoginModule } from './modules/login/login.module';
import { SharedModule } from './modules/shared/shared.module';

import { AppComponent } from './app.component';

import { ButtonModule } from 'primeng/button'
import { DialogModule } from 'primeng/dialog'
import { InputTextModule } from 'primeng/inputtext'
import { PasswordModule } from 'primeng/password'
import { PanelMenuModule } from 'primeng/panelmenu'

import { LoginService } from './modules/shared/services/login.service';
import { CreateAccountService }  from './modules/shared/services/create-account.service'

import { HeaderComponent } from './modules/front/components/header/header.component';
import { FrontModule } from './modules/front/front.module';

@NgModule({
  declarations: [
    AppComponent,
  ],
  imports: [
    BrowserModule,
    HttpClientModule,
    AppRoutingModule,
    ReactiveFormsModule,
    BrowserAnimationsModule,
    LoginModule,
    SharedModule,
    ButtonModule,
    DialogModule,
    InputTextModule,
    PasswordModule,
    PanelMenuModule,
    FrontModule
  ],
  exports: [
    LoginModule,
    ButtonModule,
    DialogModule,
    InputTextModule,
    PasswordModule,
    PanelMenuModule,
    FrontModule
  ],
  providers: [
    provideClientHydration(),
    LoginService,
    CreateAccountService
  ],
  bootstrap: [AppComponent]
})
export class AppModule implements OnInit { 
  constructor ( ){
    
  }

  ngOnInit(): void {}
  
}
