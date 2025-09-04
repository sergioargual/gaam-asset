import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { CompanyRoutingModule } from './company-routing.module';
import { FooterComponent } from '../../components/footer/footer.component';
import { HeroSectionComponent } from '../../components/hero-section/hero-section.component';
import { ImagePanelComponent } from '../../components/image-panel/image-panel.component';
import { HttpClient } from '@angular/common/http';
import { TranslateModule, TranslateLoader } from '@ngx-translate/core';
import { createTranslateLoader } from '../shared/shared.module';


@NgModule({
  declarations: [],
  imports: [
    CommonModule,
    CompanyRoutingModule,
    HeroSectionComponent,
    ImagePanelComponent
  ]
})
export class CompanyModule { }
