import { NgModule } from '@angular/core';
import { RouterModule, Routes, PreloadAllModules } from '@angular/router';

import { HomePageComponent } from './components/home-page/home-page.component'
import { ValidationEmailComponent } from './components/validation-email/validation-email.component'

const routes: Routes = [
	{ path: '', component: HomePageComponent, title: 'PRIMMO-La gestion locative 360° !', pathMatch: 'full' },
	{ path: 'acceuil', component: HomePageComponent, title: 'PRIMMO-La gestion locative 360° !', pathMatch: 'full' },
	{ path: 'backoffice', loadChildren: () => import( './modules/backoffice/backoffice.module').then( m => m.BackOfficeModule ), title: 'PRIMMO-BO' },
	{ path: 'validerEmailCompte/:email_uuid', component: ValidationEmailComponent, title: 'PRIMMO-La gestion locative 360° !', pathMatch: 'full' },
	{ path: '**', redirectTo: '' }
	]

@NgModule({
  imports: [RouterModule.forRoot(routes, { enableTracing: true, preloadingStrategy: PreloadAllModules } )],
  exports: [RouterModule]
})
export class AppRoutingModule { }
