import { TranslateLoader } from '@ngx-translate/core';
import { HttpClient } from '@angular/common/http';
import { catchError, Observable, of } from 'rxjs';

export class CustomTranslateLoader implements TranslateLoader {
  constructor(private http: HttpClient) {}

  getTranslation(lang: string): Observable<any> {

    return this.http.get(`./assets/i18n/${lang}.json`).pipe(
      catchError(() => {
        // Si falla, intentar con el lenguaje base (ej: es)
        const baseLang = lang.split('-')[0];
        return this.http.get(`./assets/i18n/${baseLang}.json`).pipe(
          catchError(() => {
            // Si todo falla, devolver objeto vacío
            console.warn(`No se encontraron traducciones para ${lang}`);
            return of({});
          })
        );
      })
    );
    
  }
}

// Factory
export function HttpLoaderFactory(http: HttpClient) {
  return new CustomTranslateLoader(http);
}