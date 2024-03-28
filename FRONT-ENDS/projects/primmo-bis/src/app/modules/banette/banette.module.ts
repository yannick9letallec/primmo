import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { BanetteComponent } from './banette.component';
import { BanetteRoutingModule } from './banette-routing.module'


@NgModule({
  declarations: [
    BanetteComponent
  ],
  imports: [
    CommonModule,
    BanetteRoutingModule
  ]
})
export class BanetteModule { }
