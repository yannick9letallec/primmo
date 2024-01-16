// Angular
import { NgModule } from '@angular/core'
import { ReactiveFormsModule } from '@angular/forms'
import { BrowserModule, provideClientHydration } from '@angular/platform-browser'

// Modules & Components
import { AppRoutingModule } from './app-routing.module'
import { AppComponent } from './app.component';
import { LoginComponent } from './components/login/login.component'

// Services
import { LoginService } from './services/login.service'

@NgModule({
  declarations: [
    AppComponent,
    LoginComponent
  ],
  imports: [
    BrowserModule,
    AppRoutingModule,
    ReactiveFormsModule
  ],
  providers: [
    provideClientHydration(),
    LoginService 
  ],
  bootstrap: [AppComponent]
})
export class AppModule { }
