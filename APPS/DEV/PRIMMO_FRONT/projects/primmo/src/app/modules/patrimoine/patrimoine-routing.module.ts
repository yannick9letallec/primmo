import { NgModule } from "@angular/core"
import { RouterModule, Routes } from "@angular/router"

import { PatrimoineComponent } from "./components/patrimoine.component"

import { GroupesPhysiquesComponent } from "./components/groupes-physiques/groupes-physiques.component"
import { GroupesPhysiquesAjoutComponent } from "./components/groupes-physiques-ajout/groupes-physiques-ajout.component"

import { GroupesLogiquesComponent } from "./components/groupes-logiques/groupes-logiques.component"
import { GroupesLogiquesAjoutComponent } from "./components/groupes-logiques-ajout/groupes-logiques-ajout.component"

import { ActifsComponent } from "./components/actifs/actifs.component"
import { ActifsAjoutComponent } from "./components/actifs-ajout/actifs-ajout.component"

import { TypeActifComponent } from "./components/type-actif/type-actif.component"
import { TypeActifAjoutComponent } from "./components/type-actif-ajout/type-actif-ajout.component"

import { ListerActifsResolver } from "../../resolvers/lister-actifs.resolver"
import { ListerTypesActifResolver } from "../../resolvers/lister-types-actif.resolver"
import { ListerGroupesPhysiquesResolver } from "../../resolvers/lister-groupes-physiques.resolver"
import { ListerTypesGroupePhysiqueResolver } from "../../resolvers/lister-types-groupe-physique.resolver"
import { ListerGroupesLogiquesResolver } from "../../resolvers/lister-groupes-logiques.resolver"
import { ListerTypesDetentionResolver } from "../../resolvers/lister-types-detention.resolver"
import { ListerTypesExploitationResolver } from "../../resolvers/lister-types-exploitation.resolver"

const routes: Routes = [
	{
		path: "",
		component: PatrimoineComponent,
		children: [
			{ path: "**", redirectTo: "./backoffice" },
		],
	},
	{
		path: "groupes-physiques",
		component: GroupesPhysiquesComponent,
		children: [],
		resolve: { "listeGroupesPhysiques": ListerGroupesPhysiquesResolver },
	},
	{
		path: "ajouter-groupe-physique",
		component: GroupesPhysiquesAjoutComponent,
		resolve: { 
			"listeTypesGroupePhysique": ListerTypesGroupePhysiqueResolver,
			"listeGroupesLogiques": ListerGroupesLogiquesResolver,
			"listeGroupesPhysiques": ListerGroupesPhysiquesResolver,
			"listeActif": ListerActifsResolver,
	       	},
	},
	{
		path: "groupes-logiques",
		resolve: { "listeGroupesLogiques": ListerGroupesLogiquesResolver },
		component: GroupesLogiquesComponent,
		children: [],
	},
	{
		path: "ajouter-groupe-logique",
		component: GroupesLogiquesAjoutComponent,
		resolve: { "listeGroupesLogiques": ListerGroupesLogiquesResolver },
	},
	{ 
		path: "actifs", 
		component: ActifsComponent,
		resolve: { 
			"listeActifs": ListerActifsResolver 
		}
       	},
	{ 
		path: "ajouter-actif", 
		component: ActifsAjoutComponent, 
		resolve: { 
			"listeTypesActif": ListerTypesActifResolver, 
			"listeGroupesLogiques": ListerGroupesLogiquesResolver, 
			"listeGroupesPhysiques": ListerGroupesPhysiquesResolver,
			"listeTypesDetention": ListerTypesDetentionResolver, 
			"listeTypesExploitation": ListerTypesExploitationResolver, 
		},
	},
	{ path: "types-actif", component: TypeActifComponent },

]

@NgModule({
	imports: [RouterModule.forChild(routes)],
	exports: [RouterModule],
})
export class PatrimoineRoutingModule {}
