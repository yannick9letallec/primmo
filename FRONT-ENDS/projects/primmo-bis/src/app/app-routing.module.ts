import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { MainPageComponent } from './modules/front/components/main-page/main-page.component';


const routes: Routes = [
	{ path: '', component: MainPageComponent, pathMatch: 'full' },
	// { path: 'backoffice', loadChildren: () => import( './modules/backoffice/backoffice.module').then( m => m.BackOfficeModule ), title: 'PRIMMO-BO' },
	{ path: '**', redirectTo: '' }
	];

@NgModule({
  imports: [RouterModule.forRoot(routes)],
  exports: [RouterModule]
})
export class AppRoutingModule { }
