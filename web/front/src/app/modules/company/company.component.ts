import { Component } from "@angular/core";
import { CommonModule } from "@angular/common";
import { FooterComponent } from "../../components/footer/footer.component";
import { HeroSectionComponent } from "../../components/hero-section/hero-section.component";
import { ImagePanelComponent } from "../../components/image-panel/image-panel.component";
import { TranslateService } from "@ngx-translate/core";

@Component({
  selector: 'app-company',
  templateUrl: './company.component.html',
  styleUrls: ['./company.component.css'],
  standalone: true,
  imports: [
    CommonModule,
    HeroSectionComponent,
    ImagePanelComponent
],
})
export default class CompanyComponent {

  constructor(private translate: TranslateService) {
    
    
  }

}
