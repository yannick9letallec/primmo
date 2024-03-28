import { NgModule } from '@angular/core';
import { RouterModule, Routes, PreloadAllModules } from '@angular/router';

import { MainPageComponent } from './components/main-page/main-page.component';
import { ContactComponent } from './components/contact/contact.component'
import { OffreCommercialeComponent } from './components/offre-commerciale/offre-commerciale.component'

const routes: Routes = [
    { path: '', component: MainPageComponent, pathMatch: 'full', children: [
        { path: 'contact', component: ContactComponent },
        { path: 'prix', component: OffreCommercialeComponent, pathMatch: 'full' },
    ]}
]
// MainPageComponent
@NgModule({
    imports: [RouterModule.forChild(routes )],
    exports: [RouterModule]
  })
  export class FrontRoutingModule { }