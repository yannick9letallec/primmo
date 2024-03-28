import { NgModule } from '@angular/core'
import { RouterModule, Routes } from '@angular/router'

import { ButtonModule } from 'primeng/button'
import { DialogModule } from 'primeng/dialog'
import { InputTextModule } from 'primeng/inputtext'
import { PasswordModule } from 'primeng/password'
import { PanelMenuModule } from 'primeng/panelmenu'
import { InputSwitchModule } from 'primeng/inputswitch'
import { InputTextareaModule } from 'primeng/inputtextarea'
import { ListboxModule } from 'primeng/listbox'

import { BackOfficeComponent } from './components/backoffice/backoffice.component'
import { BackOfficeSideComponent } from './components/backoffice-side/backoffice-side.component';

const routes: Routes = [
    { path: '', component: BackOfficeComponent, children: [
        { path: 'inventaires', loadChildren: () => import( '../inventaire/inventaire.module' ).then( m => m.InventaireModule ), title: 'PRIMMO-BO-INVENTAIRES' },
        { path: 'locataires', loadChildren: () => import( '../locataire/locataire.module' ).then( m => m.LocataireModule ), title: 'PRIMMO-BO-LOCATAIRES' },
        { path: 'materiels', loadChildren: () => import( '../materiel/materiel.module' ).then( m => m.MaterielModule ), title: 'PRIMMO-BO-MATERIELS' },
        { path: 'banette', loadChildren: () => import( '../banette/banette.module' ).then( m => m.BanetteModule ), title: 'PRIMMO-BO-BANETTE' },
        { path: 'espace-locataire', loadChildren: () => import('../espace-locataire/espace-locataire.module').then(m => m.EspaceLocataireModule),  title: 'PRIMMO-BO-ESPACE-LOCATAIRE' },
        { path: 'patrimoine', loadChildren: () => import('../patrimoine/patrimoine.module').then(m => m.PatrimoineModule),  title: 'PRIMMO-BO-PATRIMOINE'  },
    ]},
]

@NgModule ({
    declarations: [ BackOfficeComponent, BackOfficeSideComponent ],
    imports: [ 
        RouterModule.forChild( routes ),
        ButtonModule,
        DialogModule,
        InputTextModule,
        PasswordModule,
        PanelMenuModule,
        InputSwitchModule,
        InputTextareaModule,
        ListboxModule
    ],
    exports: [
        ButtonModule,
        DialogModule,
        InputTextModule,
        PasswordModule,
        PanelMenuModule,
        InputSwitchModule,
        InputTextareaModule,
        ListboxModule
    ],
    providers: [],
})

export class BackOfficeModule {}