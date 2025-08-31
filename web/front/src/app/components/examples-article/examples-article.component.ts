import { Component } from "@angular/core";
import { CommonModule } from "@angular/common";
import { HeaderComponent } from "../header/header.component";
import { HeroSectionComponent } from "../hero-section/hero-section.component";
import { ImagePanelComponent } from "../image-panel/image-panel.component";
import { FooterComponent } from "../footer/footer.component";

@Component({
  selector: 'app-examples-article',
  templateUrl: './examples-article.component.html',
  styleUrls: ['./examples-article.component.css'],
  standalone: true,
  imports: [
    CommonModule,
    HeaderComponent,
    HeroSectionComponent,
    ImagePanelComponent,
    FooterComponent
  ],
})
export default class ExamplesArticle {}
