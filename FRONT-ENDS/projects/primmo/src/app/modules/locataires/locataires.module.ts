import { NgModule } from "@angular/core"
import { RouterModule, Routes } from '@angular/router'
import { LocatairesComponent } from './components/locataires.component'

const routes: Routes = [
    { path: '', component: InventairesComponent }
]
@NgModule({
    declarations: [],
    imports: [RouterModule.forChild( routes )],
    exports: []
})
export class LocataireModule {}