import { LOCALE_ID, NgModule } from '@angular/core';
import { AppComponent } from './app.component';
import { AppRoutingModule } from './app-routing.module';
import { BrowserModule } from '@angular/platform-browser';
import { BrowserAnimationsModule } from '@angular/platform-browser/animations';
import { TranslateLoader, TranslateModule, TranslateService } from '@ngx-translate/core';
import { HTTP_INTERCEPTORS, HttpClient} from '@angular/common/http';
import { TopBarComponent } from './components/top-bar/top-bar.component';
import { TranslateHttpLoader } from '@ngx-translate/http-loader';
import { CustomHttpInterceptor } from './interceptors/http.interceptor';
import { LoaderInterceptor } from './interceptors/loader.interceptor';
import { Observable } from 'rxjs/internal/Observable';
import { provideHttpClient } from '@angular/common/http';
import { FooterComponent } from './components/footer/footer.component';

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
    TranslateModule.forRoot({
      loader: {
        provide: TranslateLoader,
        useFactory: HttpLoaderFactory,
        deps: [HttpClient]
      }
    }),
  ],
  providers: [
  
  provideHttpClient(),
  // {
  //   provide: HTTP_INTERCEPTORS,
  //   useClass: CustomHttpInterceptor,
  //   multi: true
  // },
  {
    provide: HTTP_INTERCEPTORS,
    useClass: LoaderInterceptor,
    multi: true
  },
  { 
    provide: LOCALE_ID, 
    useValue: "es" 
  }
],
  bootstrap: [AppComponent]
})
export class AppModule { }

export function HttpLoaderFactory(http: HttpClient) {
  // return new TranslateHttpLoader();
}

