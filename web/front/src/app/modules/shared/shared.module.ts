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
import { MatDialogContent, MatDialogActions, MatDialogModule} from "@angular/material/dialog";
import { MatCheckboxModule } from '@angular/material/checkbox';
import { InputTextComponent } from '../../components/input-text/input-text.component';
import { InputSelectComponent } from '../../components/input-select/input-select.component';
import { ErrorDialogComponent } from '../../components/error-dialog/error-dialog.component';
import { FilterSelectComponent } from '../../components/filter-select/filter-select.component';
import { FilterTextComponent } from '../../components/filter-text/filter-text.component';
import { FiltersComponent } from '../../components/filters/filters.component';
import { MatIconModule } from '@angular/material/icon';
import { MatFormFieldModule } from '@angular/material/form-field'
import { PaginationComponent } from '../../components/pagination/pagination.component';


@NgModule({
  declarations: [
    ColumnsFilterPipe,
    QuestionDialogComponent,
    InputTextComponent,
    InputSelectComponent,
    ErrorDialogComponent,
    FilterSelectComponent,
    FilterTextComponent,
    FiltersComponent,
    PaginationComponent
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
    MatDialogModule,
    MatCheckboxModule,
    MatIconModule,
    MatFormFieldModule
  ],
  exports: [
    ColumnsFilterPipe,
    InputTextComponent,
    InputSelectComponent,
    ErrorDialogComponent,
    FilterSelectComponent,
    FilterTextComponent,
    FiltersComponent,
    PaginationComponent
  ],
  providers: [provideHttpClient(withInterceptorsFromDi())]
})
export class SharedModule { }
