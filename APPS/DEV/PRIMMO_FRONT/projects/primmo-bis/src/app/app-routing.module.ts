import { NgModule } from '@angular/core';
import { RouterModule, Routes, PreloadAllModules } from '@angular/router';
import { MainPageComponent } from './modules/front/components/main-page/main-page.component';
import { OffreCommercialeComponent } from './modules/front/components/offre-commerciale/offre-commerciale.component';
import { ValiderEmailCompteComponent } from './modules/front/components/valider-compte/valider-email-compte.component';


const routes: Routes = [
  { path: 'backoffice', loadChildren: () => import( './modules/backend/backoffice.module').then( m => m.BackOfficeModule ), title: 'PRIMMO-BO'},
	//{ path: 'front', loadChildren: () => import( './modules/front/front.module').then( m => m.FrontModule ), title: 'PRIMMO-BO', pathMatch: 'full' },
  { path: 'validerEmailCompte/:token_validation_email', component: ValiderEmailCompteComponent, title: "Validation de l'email de votre compte Primmo", pathMatch: 'full' },
  { path: 'validerEmailCompte', redirectTo: '', pathMatch: 'full' },
  { path: '', component: MainPageComponent, pathMatch: 'full' },
  { path: '**', redirectTo: '' }
	];

@NgModule({
  imports: [RouterModule.forRoot(routes, { enableTracing: true })], // , preloadingStrategy: PreloadAllModules 
  exports: [RouterModule]
})
export class AppRoutingModule { }
