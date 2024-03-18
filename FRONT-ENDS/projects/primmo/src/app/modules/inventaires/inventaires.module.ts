import { NgModule } from '@angular/core'
import { RouterModule, Routes } from '@angular/router'
import { InventairesComponent } from './components/inventaires.component'

const routes: Routes = [
    { path: '', component: InventairesComponent, pathMatch: 'full' }
]

@NgModule( {
    declarations: [ InventairesComponent ],
    imports: [ RouterModule.forChild( routes ) ],
    exports: [  ]

})

export class InventairesModule {}