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
    items: [ 
      { label: 'Groupes Physiques',
      routerLink: [ '/backoffice/patrimoine/groupes-physiques'] // , { outlets: { 'testing-outlet': 'banette' } } 
      }, 
      { label: 'Groupes Logiques',
      routerLink: [ '/backoffice/patrimoine/groupes-logiques'] // , { outlets: { 'testing-outlet': 'banette' } } 
      },
      { label: 'Propriétées',
      routerLink: [ '/backoffice/patrimoine/proprietees' ]
      }
    ]}, {
    label: 'LOCATAIRES',
    routerLink: [ '/backoffice/locataires' ]
    }, {
    label: 'ESPACE LOCATAIRE',
    routerLink: [ '/backoffice/espace-locataire' ] 
   }, {
    label: 'INVENTAIRES',
    routerLink: [ '/backoffice/inventaires' ] //, { outlets: { '': [ '/backoffice'], 'bo-main-content': ['/backoffice/inventaires'] } } ]
   }, {
    label: 'MATERIELS',
    routerLink: [ '/backoffice/materiels' ]
}]

}
