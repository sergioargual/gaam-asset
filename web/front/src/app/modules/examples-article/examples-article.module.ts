import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { ExamplesArticleRoutingModule } from './examples-article-routing.module';
import { FooterComponent } from '../../components/footer/footer.component';
import { HeaderComponent } from '../../components/header/header.component';
import { HeroSectionComponent } from '../../components/hero-section/hero-section.component';
import { ImagePanelComponent } from '../../components/image-panel/image-panel.component';


@NgModule({
  declarations: [],
  imports: [
    CommonModule,
    ExamplesArticleRoutingModule,
    HeaderComponent,
    HeroSectionComponent,
    ImagePanelComponent,
    FooterComponent
  ]
})
export class ExamplesArticleModule { }
