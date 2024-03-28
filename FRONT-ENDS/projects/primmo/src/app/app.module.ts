// Angular
import { NgModule } from '@angular/core'
import { ReactiveFormsModule } from '@angular/forms'
import { BrowserModule, provideClientHydration } from '@angular/platform-browser'
import { BrowserAnimationsModule } from '@angular/platform-browser/animations'

// Modules 
import { AppRoutingModule } from './app-routing.module'
import { BackOfficeModule } from './modules/backoffice/backoffice.module'

// Components
import { AppComponent } from './app.component';
import { LoginComponent } from './components/login/login.component'
import { HomePageComponent } from './components/home-page/home-page.component'
import { HeaderComponent } from './components/header/header.component'
import { FooterComponent } from './components/footer/footer.component'

// Services
import { LoginService } from './services/login.service'

// PRIME NG
import { ButtonModule } from 'primeng/button'
import { DialogModule } from 'primeng/dialog'
import { InputTextModule } from 'primeng/inputtext'
import { PasswordModule } from 'primeng/password'
import { PanelMenuModule } from 'primeng/panelmenu'


@NgModule({
  declarations: [
    AppComponent,
    LoginComponent,
    HomePageComponent,
    HeaderComponent,
    FooterComponent,
  ],
  imports: [
    BrowserModule,
    BrowserAnimationsModule,
    AppRoutingModule,
    ReactiveFormsModule,
    BackOfficeModule,
    ButtonModule,
    DialogModule,
    InputTextModule,
    PasswordModule,
    PanelMenuModule
  ],
  exports: [
    ReactiveFormsModule,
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
export class AppModule { }
