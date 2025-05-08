import { Component, ViewEncapsulation } from '@angular/core';

@Component({
  selector: 'footer',
  templateUrl: './footer.component.html',
  styleUrl: './footer.component.sass',
  encapsulation: ViewEncapsulation.None
})
export class FooterComponent {
  public currentYear = new Date().getFullYear()

}
