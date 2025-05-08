import { NgModule } from '@angular/core'
import { RouterModule, Routes } from '@angular/router'
import { InventairesComponent } from './components/inventaires.component'
import { InventairesRoutingModule } from './inventaires-routing.module'

@NgModule( {
    declarations: [ InventairesComponent ],
    imports: [ InventairesRoutingModule ],
    exports: [  ]

})

export class InventairesModule {}