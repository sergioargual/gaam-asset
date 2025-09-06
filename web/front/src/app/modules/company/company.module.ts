import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { CompanyRoutingModule } from './company-routing.module';
import { HeroSectionComponent } from '../../components/hero-section/hero-section.component';


@NgModule({
  declarations: [],
  imports: [
    CommonModule,
    CompanyRoutingModule,
    HeroSectionComponent
  ]
})
export class CompanyModule { }
