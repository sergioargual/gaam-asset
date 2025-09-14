import { LOCALE_ID, NgModule } from '@angular/core';
import { AppComponent } from './app.component';
import { AppRoutingModule } from './app-routing.module';
import { BrowserModule } from '@angular/platform-browser';
import { BrowserAnimationsModule } from '@angular/platform-browser/animations';
import { TranslateLoader, TranslateModule, TranslateService } from '@ngx-translate/core';
import { HTTP_INTERCEPTORS, HttpClient, HttpClientModule, withInterceptorsFromDi} from '@angular/common/http';
import { TopBarComponent } from './components/top-bar/top-bar.component';
import { TranslateHttpLoader } from '@ngx-translate/http-loader';
import { CustomHttpInterceptor } from './interceptors/http.interceptor';
import { LoaderInterceptor } from './interceptors/loader.interceptor';
import { Observable } from 'rxjs/internal/Observable';
import { provideHttpClient } from '@angular/common/http';
import { FooterComponent } from './components/footer/footer.component';
import { CustomTranslateLoader, HttpLoaderFactory } from './core/CustomTranslateLoader';
import { provideAnimationsAsync } from '@angular/platform-browser/animations/async';
import { MatButtonModule } from '@angular/material/button';
import { MatCardModule } from '@angular/material/card';

@NgModule({
  declarations: [
    AppComponent,
    TopBarComponent,
    FooterComponent
  ],
  imports: [
    AppRoutingModule,
    BrowserModule,
    BrowserAnimationsModule,
    MatButtonModule,
    MatCardModule,
    TranslateModule.forRoot({
      loader: {
        provide: TranslateLoader,
        useFactory: HttpLoaderFactory,
        deps: [HttpClient]  // ← HttpClient como dependencia
      }
    })
  ],
  providers: [
    provideHttpClient(withInterceptorsFromDi()),
    provideAnimationsAsync()
  ],
  bootstrap: [AppComponent]
})
export class AppModule { }



