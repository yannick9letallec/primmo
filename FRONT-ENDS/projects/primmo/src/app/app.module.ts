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
/*
import { PatrimoineHomePageComponent } from './components/patrimoine/patrimoine-home-page/patrimoine-home-page.component'
import { LocataireHomePageComponent } from './components/locataire/locataire-home-page/locataire-home-page.component'
import { InventaireHomePageComponent } from './components/locataire/inventaire-home-page/inventaire-home-page.component'
import { MaterielHomePageComponent } from './components/locataire/materiel-home-page/materiel-home-page.component'
import { PatrimoineGroupesLogiquesComponent } from './components/patrimoine/patrimoine-groupes-logiques/patrimoine-groupes-logiques.component'
import { EspaceLocatairesComponent } from './components/espace-locataires/espace-locataires.component'
import { BanetteComponent } from './components/banette/banette.component'
import { PatrimoineGroupesLogiquesListComponent } from './components/patrimoine/patrimoine-groupes-logiques/list/list.component'
import { PatrimoineGroupesLogiquesFormComponent } from './components/patrimoine/patrimoine-groupes-logiques/form/form.component'
   PatrimoineHomePageComponent,
    LocataireHomePageComponent,
    InventaireHomePageComponent,
    MaterielHomePageComponent,
    PatrimoineGroupesLogiquesComponent,
    EspaceLocatairesComponent,
    BanetteComponent,
    PatrimoineGroupesLogiquesListComponent,
    PatrimoineGroupesLogiquesFormComponent
*/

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
