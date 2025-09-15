import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { CompanyRoutingModule } from './company-routing.module';
import { HeroSectionComponent } from '../../components/hero-section/hero-section.component';
import { NgxSkeletonLoaderModule } from 'ngx-skeleton-loader';
import { TranslateLoader, TranslateModule } from '@ngx-translate/core';
import CompanyComponent from './company.component';
import { SharedModule } from '../shared/shared.module';
import { TranslateHttpLoader } from '@ngx-translate/http-loader';
import { CustomTranslateLoader, HttpLoaderFactory } from '../../core/CustomTranslateLoader';
import { BrowserModule } from '@angular/platform-browser';
import { HTTP_INTERCEPTORS, HttpClient, HttpClientModule, provideHttpClient, withInterceptorsFromDi} from '@angular/common/http';
import { provideAnimationsAsync } from '@angular/platform-browser/animations/async';
import { ColumnsFilterPipe } from '../../pipes/ColumnsFilterPipe';


@NgModule({
  declarations: [CompanyComponent, ColumnsFilterPipe],
  imports: [
    CommonModule,
    CompanyRoutingModule,
    HeroSectionComponent,
    NgxSkeletonLoaderModule,
    SharedModule,
    TranslateModule.forChild({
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
 
})
export class CompanyModule { }
