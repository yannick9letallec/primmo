import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';

// import { ListerTypesDocumentResolver } from "../../resolvers/lister-types-document.resolver"

import { LocatairesComponent } from './components/locataires.component';
import { LocatairesAjoutComponent } from './components/locataires-ajout/locataires-ajout.component';

const routes: Routes = [
    { 
	    path: '', component: LocatairesComponent,
	    children: [
		{ path: "**", redirectTo: "./backoffice" },
	    ]
    },{ 
		path: "ajouter-locataire", 
		component: LocatairesAjoutComponent, 
		/*
		resolve: { 
			"listeCategoriesEquipement": ListerCategoriesEquipementResolver, 
			"listeEtatsEquipement": ListerEtatsEquipementResolver, 
			"listeTypesDocument": ListerTypesDocumentResolver, 
			"listePeriodesEntretientEquipement": ListerPeriodesEntretientEquipementResolver, 
		},
	       */
		data: { domaine: '4' }
	}
]

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class LocataireRoutingModule { }

