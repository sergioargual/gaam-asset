import { Component, OnInit } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';

@Component({
  selector: 'app-root',
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.scss']
})
export class AppComponent {
  constructor(private translate: TranslateService) {

    translate.setFallbackLang('es-ES'); 
    console.log('Idioma fallback:', this.translate.getFallbackLang);

    // 2. Intentar usar idioma del navegador
    const browserLang = translate.getCurrentLang();
    const availableLangs = ['es-EN', 'en-EN', 'fr-FR'];

    console.log('Idiomas disponibles:', this.translate.getLangs());
    console.log('Idioma actual:', this.translate.getCurrentLang);
    
    // 3. Usar idioma disponible o fallback
    if (availableLangs.includes(browserLang)) {
      translate.use(browserLang);
    } else {
      translate.use('es-ES'); 
    }                   
    
  }

}
