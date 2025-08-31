import { LOCALE_ID, NgModule } from '@angular/core';
import { AppComponent } from './app.component';
import { AppRoutingModule } from './app-routing.module';
import { ExamplesArticleModule } from './modules/examples-article/examples-article.module';
import ExamplesArticle from './modules/examples-article/examples-article.component';
import { BrowserModule } from '@angular/platform-browser';
import { BrowserAnimationsModule } from '@angular/platform-browser/animations';

@NgModule({
  declarations: [
    AppComponent

  ],
  imports: [
    AppRoutingModule,
    ExamplesArticleModule,
    ExamplesArticle,
    BrowserModule,
    BrowserAnimationsModule
  ],
  providers: [
  { provide: LOCALE_ID, useValue: "es" }],
  bootstrap: [AppComponent]
})
export class AppModule { }
