import { NgModule } from '@angular/core'

import { ButtonModule } from 'primeng/button'
import { DialogModule } from 'primeng/dialog'
import { InputTextModule } from 'primeng/inputtext'
import { PasswordModule } from 'primeng/password'
import { PanelMenuModule } from 'primeng/panelmenu'

import { BackOfficeRoutingModule } from './backoffice-routing.module'
import { BackOfficeComponent } from './components/backoffice/backoffice.component'
import { BackOfficeSideComponent } from './components/backoffice-side/backoffice-side.component'
import { FrontModule } from '../front/front.module'
import { InventairesModule } from '../inventaires/inventaires.module'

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

@NgModule ({
    declarations: [ BackOfficeComponent, BackOfficeSideComponent ],
    imports: [ 
        BackOfficeRoutingModule,
        FrontModule,
        InventairesModule,
        ButtonModule,
        DialogModule,
        InputTextModule,
        PasswordModule,
        PanelMenuModule,
    ],
    exports: [
        ButtonModule,
        DialogModule,
        InputTextModule,
        PasswordModule,
        PanelMenuModule 
    ],
    providers: [],
})

export class BackOfficeModule {}