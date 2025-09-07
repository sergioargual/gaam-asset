import { Component, OnInit } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';

@Component({
  selector: 'app-root',
  templateUrl: './app.component.html',
  styleUrls: ['./app.component.scss']
})
export class AppComponent {
  constructor(private translate: TranslateService) {}
  title = 'front';
  // ngOnInit() {
  //   // Verificar que las traducciones se cargan
  //   this.translate.get('navigation.title').subscribe((translation: string) => {
  //     console.log('Traducción cargada:', translation);
  //   });
    
  //   // Verificar idioma actual
  //   console.log('Idioma actual:', this.translate.currentLang);
  // }
}
