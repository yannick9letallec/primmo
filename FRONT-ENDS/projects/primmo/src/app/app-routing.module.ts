import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';

import { HomePageComponent } from './components/home-page/home-page.component'
import { BackOfficeComponent } from './components/backoffice/backoffice.component'
import { PatrimoineHomePageComponent } from './components/patrimoine/patrimoine-home-page/patrimoine-home-page.component'
import { LocataireHomePageComponent } from './components/locataire/locataire-home-page/locataire-home-page.component'
import { InventaireHomePageComponent } from './components/locataire/inventaire-home-page/inventaire-home-page.component'
import { MaterielHomePageComponent } from './components/locataire/materiel-home-page/materiel-home-page.component'
import { PatrimoineGroupesLogiquesComponent } from './components/patrimoine/patrimoine-groupes-logiques/patrimoine-groupes-logiques.component'
import { PatrimoineProprieteesComponent } from './components/patrimoine/patrimoine-proprietees/patrimoine-proprietees.component'
import { EspaceLocatairesComponent } from './components/espace-locataires/espace-locataires.component'
import { BanetteComponent } from './components/banette/banette.component'

const routes: Routes = [
	{ path: '', component: HomePageComponent, title: 'PRIMMO-Solution Immo 360° !', pathMatch: 'full' },
	{ path: 'backoffice', component: BackOfficeComponent, title: 'PRIMMO-BO', children: [
			{ path: 'patrimoine', children: [
				{ path: 'groupes-logiques', component: PatrimoineGroupesLogiquesComponent },	
				{ path: 'proprietees', component: PatrimoineProprieteesComponent },
				{ path: 'banette', component: BanetteComponent, outlet: 'testing-outlet' },
			]},
       		{ path: 'locataires', component: LocataireHomePageComponent },
       		{ path: 'inventaires', component: InventaireHomePageComponent },
       		{ path: 'materiels', component: MaterielHomePageComponent },
			{ path: 'espace-locataire', component: EspaceLocatairesComponent },
			{ path: '**', redirectTo: 'backoffice' }
	]},
	{ path: '**', redirectTo: '' }
	]

@NgModule({
  imports: [RouterModule.forRoot(routes, { enableTracing: true } )],
  exports: [RouterModule]
})
export class AppRoutingModule { }
