import { Component } from "@angular/core";
import { CommonModule } from "@angular/common";
import { HeaderComponent } from "../../components/header/header.component";
import { FooterComponent } from "../../components/footer/footer.component";
import { HeroSectionComponent } from "../../components/hero-section/hero-section.component";
import { ImagePanelComponent } from "../../components/image-panel/image-panel.component";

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
