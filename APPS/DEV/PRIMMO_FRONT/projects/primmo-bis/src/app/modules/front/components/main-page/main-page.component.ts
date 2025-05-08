import { Component, ViewEncapsulation } from '@angular/core';
import { Router } from '@angular/router';

@Component({
  selector: 'main-page',
  templateUrl: './main-page.component.html',
  styleUrl: './main-page.component.sass',
  encapsulation: ViewEncapsulation.None
})
export class MainPageComponent {
  constructor( private router: Router ){}
}
