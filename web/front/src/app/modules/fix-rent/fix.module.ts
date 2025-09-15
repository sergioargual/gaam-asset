import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { FixRoutingModule } from './fix-routing.module';
import { HttpClient, provideHttpClient, withInterceptorsFromDi } from '@angular/common/http';
import { TranslateModule, TranslateLoader } from '@ngx-translate/core';
import { NgxSkeletonLoaderModule } from 'ngx-skeleton-loader';
import { HttpLoaderFactory } from '../../core/CustomTranslateLoader';
import { SharedModule } from '../shared/shared.module';
import { provideAnimationsAsync } from '@angular/platform-browser/animations/async';
import { FixComponent } from './fix.component';
import { ColumnsFilterPipe } from '../../pipes/ColumnsFilterPipe';


@NgModule({
  declarations: [FixComponent],
  imports: [
    CommonModule,
    FixRoutingModule,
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
export class FixModule { }
