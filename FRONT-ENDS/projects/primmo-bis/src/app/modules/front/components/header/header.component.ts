import { Component, ViewEncapsulation } from '@angular/core';
import {Router, ActivatedRoute} from '@angular/router';

@Component({
  selector: 'header',
  templateUrl: './header.component.html',
  styleUrl: './header.component.sass',
  encapsulation: ViewEncapsulation.None
})
export class HeaderComponent {
  constructor( private activeRoute: ActivatedRoute, private router: Router ){}

}
