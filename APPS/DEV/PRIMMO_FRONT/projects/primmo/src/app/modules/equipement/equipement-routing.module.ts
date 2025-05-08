import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';

import { ListerTypesDocumentResolver } from "../../resolvers/lister-types-document.resolver"

import { ListerEquipementsResolver } from "../../resolvers/lister-equipements.resolver"
import { ListerEtatsEquipementResolver } from "../../resolvers/lister-etats-equipement.resolver"
import { ListerPeriodesEntretientEquipementResolver } from "../../resolvers/lister-periodes-entretient-equipement.resolver"
import { ListerCategoriesEquipementResolver } from "../../resolvers/lister-categories-equipement.resolver"

import { EquipementsComponent } from './components/equipements.component';
import { EquipementsAjoutComponent } from './components/equipements-ajout/equipements-ajout.component';

const routes: Routes = [	
  { 
		path: "", 
		component: EquipementsComponent,
		resolve: { 
			"listeEquipements": ListerEquipementsResolver 
		},
		children: [
			{ path: "**", redirectTo: "./backoffice" },
		]
  },
	{ 
		path: "ajouter-equipement", 
		component: EquipementsAjoutComponent, 
		resolve: { 
			"listeCategoriesEquipement": ListerCategoriesEquipementResolver, 
			"listeEtatsEquipement": ListerEtatsEquipementResolver, 
			"listeTypesDocument": ListerTypesDocumentResolver, 
			"listePeriodesEntretientEquipement": ListerPeriodesEntretientEquipementResolver, 
		},
		data: { domaine: '5' }
	}
];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class EquipementRoutingModule { }
