import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { BiensModule } from '../biens/biens.module';
import { PatrimoineHomePageComponent } from './patrimoineHomePage/patrimoine-home-page/patrimoine-home-page.component';



@NgModule({
  declarations: [
    PatrimoineHomePageComponent
  ],
  imports: [
    CommonModule,
    BiensModule
  ]
})
export class PatrimoineModule { }
