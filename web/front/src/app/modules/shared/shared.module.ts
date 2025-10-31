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
import { MatAutocompleteModule } from '@angular/material/autocomplete';
import { InputAutocompleteComponent } from '../../components/input-autocomplete/input-autocomplete.component';
import { InputCheckboxComponent } from '../../components/input-checkbox/input-checkbox.component';
import { InputCronFormatComponent } from '../../components/input-cron-format/input-cron-format.component';
import { InputExportImportComponent } from '../../components/input-export-import/input-export-import.component';
import { MatChipsModule } from '@angular/material/chips';
import { LiabilityFiltersComponent } from '../../components/liability-filters/liability-filters.component';
import { FileUploadComponent } from '../../components/file-upload/file-upload.component';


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
    PaginationComponent,
    InputCheckboxComponent,
    InputAutocompleteComponent,
    InputExportImportComponent,
    InputCronFormatComponent,
    LiabilityFiltersComponent,
    FileUploadComponent
  ],
  imports: [
    NgxSkeletonLoaderModule,
    MatAutocompleteModule,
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
    MatFormFieldModule,
    MatChipsModule,
  ],
  exports: [
    ColumnsFilterPipe,
    InputTextComponent,
    InputSelectComponent,
    ErrorDialogComponent,
    FilterSelectComponent,
    FilterTextComponent,
    FiltersComponent,
    PaginationComponent,
    InputCheckboxComponent,
    InputAutocompleteComponent,
    InputExportImportComponent,
    InputCronFormatComponent,
    LiabilityFiltersComponent,
    FileUploadComponent
  ],
  providers: [provideHttpClient(withInterceptorsFromDi())]
})
export class SharedModule { }
