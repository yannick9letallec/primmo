import { NgModule } from '@angular/core'
import { RouterModule, Routes } from '@angular/router'

import { InventairesModule } from '../inventaires/inventaires.module'
import { ButtonModule } from 'primeng/button'
import { DialogModule } from 'primeng/dialog'
import { InputTextModule } from 'primeng/inputtext'
import { PasswordModule } from 'primeng/password'
import { PanelMenuModule } from 'primeng/panelmenu'

import { BackOfficeComponent } from './components/backoffice/backoffice.component'
import { BackOfficeSideComponent } from './components/backoffice-side/backoffice-side.component'

/*
import { LocataireHomePageComponent } from './components/locataire/locataire-home-page/locataire-home-page.component'
import { BanetteComponent } from '../../components/banette/banette.component'
import { PatrimoineHomePageComponent } from '../../components/patrimoine/patrimoine-home-page/patrimoine-home-page.component'
import { InventaireHomePageComponent } from './components/locataire/inventaire-home-page/inventaire-home-page.component'
import { MaterielHomePageComponent } from './components/locataire/materiel-home-page/materiel-home-page.component'
import { PatrimoineGroupesLogiquesComponent } from './components/patrimoine/patrimoine-groupes-logiques/patrimoine-groupes-logiques.component'
import { PatrimoineProprieteesComponent } from './components/patrimoine/patrimoine-proprietees/patrimoine-proprietees.component'
import { EspaceLocatairesComponent } from './components/espace-locataires/espace-locataires.component'
import { InventairesModules } from '../inventaires/inventaires.module';
loadChildren: () => import( '../inventaires/inventaires.module').then( m => m.InventairesModules ),
*/

const routes: Routes = [
    { path: '', component: BackOfficeComponent, children: [
        { path: 'inventaires', loadChildren: () => import( '../inventaires/inventaires.module' ).then( m => m.InventairesModule ), title: 'PRIMMO-BO-INVENTAIRES' },
    ]}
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
]

@NgModule ({
    declarations: [ BackOfficeComponent, BackOfficeSideComponent ],
    imports: [ 
        RouterModule.forChild( routes ),
        ButtonModule,
        DialogModule,
        InputTextModule,
        PasswordModule,
        PanelMenuModule ,
        InventairesModule
    ],
    exports: [
        RouterModule,
        ButtonModule,
        DialogModule,
        InputTextModule,
        PasswordModule,
        PanelMenuModule 
    ],
    providers: [],
})

export class BackOfficeModule {}