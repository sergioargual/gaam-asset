import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { TranslateLoader, TranslateModule } from '@ngx-translate/core';
import { HttpClient, provideHttpClient, withInterceptorsFromDi } from '@angular/common/http';
import { TranslateHttpLoader } from '@ngx-translate/http-loader';
import { FormsModule, ReactiveFormsModule } from '@angular/forms';
import { NgxSkeletonLoaderModule } from 'ngx-skeleton-loader';
import { CustomTranslateLoader, HttpLoaderFactory } from '../../core/CustomTranslateLoader';
import { ColumnsFilterPipe } from '../../pipes/ColumnsFilterPipe';
import { QuestionDialogComponent } from '../../components/question-dialog/question-dialog.component';
import { MatDialogContent, MatDialogActions, MatDialogModule } from "@angular/material/dialog";
import { InputTextComponent } from '../../components/input-text/input-text.component';


@NgModule({
  declarations: [
    ColumnsFilterPipe,
    QuestionDialogComponent,
    InputTextComponent
  ],
  imports: [
    NgxSkeletonLoaderModule,
    CommonModule,
    FormsModule,
    ReactiveFormsModule,
    TranslateModule.forChild({
        loader: {
            provide: TranslateLoader,
            useFactory: HttpLoaderFactory,
            deps: [HttpClient] // ← HttpClient como dependencia
        }
    }),
    MatDialogModule
  ],
  exports: [
    ColumnsFilterPipe,
    InputTextComponent
  ],
  providers: [provideHttpClient(withInterceptorsFromDi())]
})
export class SharedModule { }
