// Angular
import { NgModule } from '@angular/core'
import { ReactiveFormsModule } from '@angular/forms'
import { BrowserModule, provideClientHydration } from '@angular/platform-browser'
import { BrowserAnimationsModule } from '@angular/platform-browser/animations'
import { HttpClientModule, HTTP_INTERCEPTORS } from '@angular/common/http'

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
import { PatrimoineService } from './services/patrimoine.service';

// Interceptors
import { EssaiInterceptor } from './interceptors/essai.interceptor';


// Resolvers
import { ListerGroupesLogiquesResolver } from './resolvers/lister-groupes-logiques.resolver';
import { ListerGroupesPhysiquesResolver } from './resolvers/lister-groupes-physiques.resolver';
import { ListerActifsResolver } from './resolvers/lister-actifs.resolver';

// PRIME NG
import { IconFieldModule } from 'primeng/iconfield';
import { InputIconModule } from 'primeng/inputicon';
import { ButtonModule } from 'primeng/button'
import { DialogModule } from 'primeng/dialog'
import { InputTextModule } from 'primeng/inputtext'
import { PasswordModule } from 'primeng/password'
import { PanelMenuModule } from 'primeng/panelmenu'
import { TableModule } from 'primeng/table';
import { DropdownModule } from 'primeng/dropdown';
import { ValidationEmailComponent } from './components/validation-email/validation-email.component';


@NgModule({
  declarations: [
    AppComponent,
    LoginComponent,
    HomePageComponent,
    HeaderComponent,
    FooterComponent,
    ValidationEmailComponent,
  ],
  imports: [
    BrowserModule,
    BrowserAnimationsModule,
    HttpClientModule,
    AppRoutingModule,
    ReactiveFormsModule,
    BackOfficeModule,
    ButtonModule,
    DialogModule,
    InputTextModule,
    PasswordModule,
    PanelMenuModule,
    TableModule
  ],
  exports: [
    ReactiveFormsModule,
    ButtonModule,
    DialogModule,
    InputTextModule,
    PasswordModule,
    PanelMenuModule,
    TableModule,
    DropdownModule 
  ],
  providers: [
    provideClientHydration(),
    LoginService, 
    PatrimoineService ,
    { 
	    provide: HTTP_INTERCEPTORS, 
	    useClass: EssaiInterceptor, 
	    multi: true 
    }
  ],
  bootstrap: [AppComponent]
})
export class AppModule { }
