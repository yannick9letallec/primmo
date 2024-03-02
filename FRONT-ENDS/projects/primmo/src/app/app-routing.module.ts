import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';

import { HomePageComponent } from './components/home-page/home-page.component'
import { BackOfficeComponent } from './components/backoffice/backoffice.component'
import { PatrimoineHomePageComponent } from './components/patrimoine/patrimoine-home-page/patrimoine-home-page.component'
import { LocataireHomePageComponent } from './components/locataire/locataire-home-page/locataire-home-page.component'
import { InventaireHomePageComponent } from './components/locataire/inventaire-home-page/inventaire-home-page.component'
import { MaterielHomePageComponent } from './components/locataire/materiel-home-page/materiel-home-page.component'

const routes: Routes = [
	{ path: '', component: HomePageComponent },
	{ path: 'backoffice', component: BackOfficeComponent, children: [
       		{ path: 'patrimoine', component: PatrimoineHomePageComponent },
       		{ path: 'locataire', component: LocataireHomePageComponent },
       		{ path: 'inventaire', component: InventaireHomePageComponent },
       		{ path: 'materiel', component: MaterielHomePageComponent },
	]}
];

@NgModule({
  imports: [RouterModule.forRoot(routes, { enableTracing: true } )],
  exports: [RouterModule]
})
export class AppRoutingModule { }
