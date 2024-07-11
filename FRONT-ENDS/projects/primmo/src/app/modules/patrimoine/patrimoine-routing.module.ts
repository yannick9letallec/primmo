import { NgModule } from '@angular/core';
import { RouterModule, Routes } from '@angular/router';
import { PatrimoineComponent } from './components/patrimoine.component';
import { GroupesPhysiquesComponent } from './components/groupes-physiques/groupes-physiques.component';
import { GroupePhysiqueAjoutComponent } from './components/groupe-physique-ajout/groupe-physique-ajout.component';
import { GroupesLogiquesComponent } from './components/groupes-logiques/groupes-logiques.component';
import { GroupesLogiquesAjoutComponent } from './components/groupes-logiques-ajout/groupes-logiques-ajout.component';
import { ProprieteesComponent } from './components/proprietees/proprietees.component';
import { ProprieteesAjoutComponent } from './components/proprietees-ajout/proprietees-ajout.component';
import { TypeActifComponent } from './components/type-actif/type-actif.component';
import { TypeActifAjoutComponent } from './components/type-actif-ajout/type-actif-ajout.component';
import { ListerGroupesLogiquesResolver } from '../../resolvers/lister-groupes-logiques.resolver';


const routes: Routes = [
  { path: '', component: PatrimoineComponent, children: [
    { path: '**', redirectTo: './backoffice' }
  ]},
  { path: 'groupes-physiques', 
	  component: GroupesPhysiquesComponent, 
	  children: []
  },
  { path: 'ajouter-groupe-physique', 
	  component: GroupePhysiqueAjoutComponent 
  },
  { path: 'groupes-logiques', 
	  component: GroupesLogiquesComponent, 
	  children: []
  },
  { path: 'ajouter-groupe-logique', 
	resolve: { 'listeGroupesLogiques': ListerGroupesLogiquesResolver },
	component: GroupesLogiquesAjoutComponent
  },
  { path: 'proprietees', 
	  component: ProprieteesComponent 
  },
  { path: 'ajouter-propriete', 
	  component: ProprieteesAjoutComponent 
  },
  { path: 'types-actif', 
	  component: TypeActifComponent 
  },
  { path: 'ajouter-type-actif', 
	  component: TypeActifAjoutComponent 
  }
];

@NgModule({
  imports: [RouterModule.forChild(routes)],
  exports: [RouterModule]
})
export class PatrimoineRoutingModule { }
