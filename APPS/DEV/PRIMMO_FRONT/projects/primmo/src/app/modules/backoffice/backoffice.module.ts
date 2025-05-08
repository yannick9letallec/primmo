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
import { DefaultComponent } from './components/default/default.component';


const routes: Routes = [
    { path: '', component: BackOfficeComponent, children: [
        { path: '', component: DefaultComponent },
        { path: 'inventaires', loadChildren: () => import( '../inventaire/inventaire.module' ).then( m => m.InventaireModule ), title: 'PRIMMO-BO-INVENTAIRES' },
        { path: 'locataires', loadChildren: () => import( '../locataire/locataire.module' ).then( m => m.LocataireModule ), title: 'PRIMMO-BO-LOCATAIRES' },
        { path: 'equipements', loadChildren: () => import( '../equipement/equipement.module' ).then( m => m.EquipementModule ), title: 'PRIMMO-BO-EQUIPEMENTS' },
        { path: 'services', loadChildren: () => import( '../service/service.module' ).then( m => m.ServiceModule ), title: 'PRIMMO-BO-SERVICES' },
        { path: 'banette', loadChildren: () => import( '../banette/banette.module' ).then( m => m.BanetteModule ), title: 'PRIMMO-BO-BANETTE' },
        { path: 'espace-locataire', loadChildren: () => import('../espace-locataire/espace-locataire.module').then(m => m.EspaceLocataireModule),  title: 'PRIMMO-BO-ESPACE-LOCATAIRE' },
        { path: 'documents', loadChildren: () => import('../document/document.module').then(m => m.DocumentModule),  title: 'PRIMMO-BO-DOCUMENT'  },
        { path: 'patrimoine', loadChildren: () => import('../patrimoine/patrimoine.module').then(m => m.PatrimoineModule),  title: 'PRIMMO-BO-PATRIMOINE'  },
    ]}, 
]

@NgModule ({
    declarations: [ BackOfficeComponent, BackOfficeSideComponent, DefaultComponent ],
    imports: [ 
        RouterModule.forChild( routes ),
        ButtonModule,
        DialogModule,
        InputTextModule,
        PasswordModule,
        PanelMenuModule,
        InputSwitchModule,
        InputTextareaModule,
	ListboxModule,
    ],
    exports: [
        ButtonModule,
        DialogModule,
        InputTextModule,
        PasswordModule,
        PanelMenuModule,
        InputSwitchModule,
        InputTextareaModule,
        ListboxModule,
    ],
    providers: [],
})

export class BackOfficeModule {}
