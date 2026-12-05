import { Component } from '@angular/core'
import { MenuItem } from 'primeng/api'


@Component({
  selector: 'backoffice-side',
  templateUrl: './backoffice-side.component.html',
  styleUrl: './backoffice-side.component.sass'
})
export class BackOfficeSideComponent {
  items: MenuItem[] = [{
    label: 'BANETTE',
    routerLink: [ '/backoffice/banette' ]
    },{
    label: 'PATRIMOINE',
    routerLink: [ '/backoffice/patrimoine' ],
    items: [ 
      { label: 'Groupes Physiques',
      routerLink: [ '/backoffice/patrimoine/groupes-physiques'] // , { outlets: { 'testing-outlet': 'banette' } } 
      },
      { label: 'Groupes Logiques',
      routerLink: [ '/backoffice/patrimoine/groupes-logiques'] // , { outlets: { 'testing-outlet': 'banette' } } 
      },
      { label: 'Actifs',
      routerLink: [ '/backoffice/patrimoine/actifs' ]
      },
    ]}, {
    label: 'LOCATAIRES',
    routerLink: [ '/backoffice/locataires' ]
    }, {
    label: 'ESPACE LOCATAIRE',
    routerLink: [ '/backoffice/espace-locataire' ] 
   }, {
    label: 'INVENTAIRES',
    routerLink: [ '/backoffice/inventaires' ]
   }, {
    label: 'EQUIPEMENTS',
    routerLink: [ '/backoffice/equipements' ]
    }, {
    label: 'SERVICES',
    routerLink: [ '/backoffice/services' ]
    }, {
    label: 'DOCUMENTS',
    routerLink: [ '/backoffice/documents' ]
    }
  ]
}
