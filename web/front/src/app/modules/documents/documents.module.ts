import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';

import { DocumentsRoutingModule } from './documents-routing.module';
import { HttpClient, provideHttpClient, withInterceptorsFromDi } from '@angular/common/http';
import { provideAnimationsAsync } from '@angular/platform-browser/animations/async';
import { TranslateModule, TranslateLoader } from '@ngx-translate/core';
import { NgxSkeletonLoaderModule } from 'ngx-skeleton-loader';
import { HttpLoaderFactory } from '../../core/CustomTranslateLoader';
import { SharedModule } from '../shared/shared.module';
import { DocumentsComponent } from './documents.component';
import { BytesAutoPipe} from '../../pipes/BytesAutoPipe';


@NgModule({
  declarations: [DocumentsComponent, BytesAutoPipe],
  imports: [
    CommonModule,
    DocumentsRoutingModule,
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
export class DocumentsModule { }
