import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { BackOfficeComponent } from './components/backoffice/backoffice.component';
import { InventairesComponent } from '../inventaires/components/inventaires.component';


   
const routes: Routes = [
  { path: 'inventaires', component: InventairesComponent }, // children: [  ]},
  { path: '', component: BackOfficeComponent, pathMatch: 'full', children: [
   // { path: 'inventaires', component: InventairesComponent, title: 'PRIMMO-BO-INVENTAIRES', outlet: 'bo-main-content' },
  ]},
  //{ path: 'inventaires', loadChildren: () => import( '../inventaires/inventaires.module' ).then( m => m.InventairesModule ), title: 'PRIMMO-BO-INVENTAIRES' },
  { path: 'locataires', loadChildren: () => import('../locataires/locataires.module').then(m => m.LocatairesModule) },
  { path: 'patrimoine', loadChildren: () => import('../patrimoine/patrimoine.module').then(m => m.PatrimoineModule) },
  { path: 'materiels', loadChildren: () => import('../materiels/materiels.module').then(m => m.MaterielsModule) },
  { path: 'banette', loadChildren: () => import('../banette/banette.module').then(m => m.BanetteModule) },
  { path: 'espace-locataire', loadChildren: () => import('../espace-locataire/espace-locataire.module').then(m => m.EspaceLocataireModule) }
]
      /* children: [
  ]}*/
      /*
  { path: 'patrimoine', children: [
      { path: 'groupes-logiques', component: PatrimoineGroupesLogiquesComponent },	
      { path: 'proprietees', component: PatrimoineProprieteesComponent },
  ],
      { path: 'locataires', component: LocataireHomePageComponent },
      { path: 'inventaires', component: InventaireHomePageComponent },
      { path: 'materiels', component: MaterielHomePageComponent },
      { path: 'espace-locataire', component: EspaceLocatairesComponent },
      { path: 'banette', component: BanetteComponent },
      { path: '**', redirectTo: 'backoffice' }
      */

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class BackOfficeRoutingModule { }
