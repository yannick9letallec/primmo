import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';

// RESOLVERS
import { ListerTypesDocumentResolver } from "../../resolvers/lister-types-document.resolver"

import { ListerActifsCiblesResolver} from "../../resolvers/lister-actifs-cibles.resolver"
import { ListerLocatairesResolver} from "../../resolvers/lister-locataires.resolver"
import { ListerLocataireSituationProResolver } from "../../resolvers/lister-locataire-situation-pro.resolver"
import { ListerLocataireStatutInterneResolver } from "../../resolvers/lister-locataire-statut-interne.resolver"

// COMPONENTS
import { LocatairesComponent } from './components/locataires.component';
import { LocatairesAjoutComponent } from './components/locataires-ajout/locataires-ajout.component';

const routes: Routes = [
    { 
	    path: '', component: LocatairesComponent,
	    children: [
		{ path: "**", redirectTo: "./backoffice" },
	    ],
	    resolve: { 
		"listeLocataires": ListerLocatairesResolver, 
	    }
    },{ 
		path: "ajouter-locataire", 
		component: LocatairesAjoutComponent, 
		resolve: { 
			"listeActifDisponible": ListerActifsCiblesResolver, 
			"listeLocataireSituationPro": ListerLocataireSituationProResolver, 
			"listeLocataireStatutInterne": ListerLocataireStatutInterneResolver, 
			"listeTypesDocument": ListerTypesDocumentResolver, 
		},
		data: { domaine: '4' }
	}
]

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class LocataireRoutingModule { }

