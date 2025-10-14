import { Component, EventEmitter, Input, Output, SimpleChanges } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import { Filters } from '../../models/Filters';
import { SelectOption } from '../../models/SelectOption';

@Component({
  selector: 'app-filters',
  templateUrl: './filters.component.html',
  styleUrls: ['./filters.component.css']
})
export class FiltersComponent {

  @Input()
  filters!: Filters

  @Output()
  filtersChange = new EventEmitter<Filters>();

  mailOptions: SelectOption[] = [];

  stateOptions: SelectOption[] = [];

  bucketOptions: SelectOption[] = [];
  driveOptions: SelectOption[] = [];

  public onGenerationValueChange(value: any){
    this.filters.generation.setValue = Math.floor(value);
    this.filtersChange.emit(this.filters);
  }
  public onFormatValueChange(value: any){
    this.filters.format.setValue = Math.floor(value);
    this.filtersChange.emit(this.filters);
  }
  public onMailValueChange(value: any){
    this.filters.mail.setValue = Math.floor(value);
    this.filtersChange.emit(this.filters);
  }
  public onStateValueChange(value: any){
    this.filters.state.setValue = Math.floor(value);
    this.filtersChange.emit(this.filters);
  }
  public onBucketValueChange(value: any){
    this.filters.bucket.setValue = Math.floor(value);
    this.filtersChange.emit(this.filters);
  }
  public onDriveValueChange(value: any){
    this.filters.drive.setValue = Math.floor(value);
    this.filtersChange.emit(this.filters);
  }

  filterDescription(){
    this.filtersChange.emit(this.filters);
  }

  filterMailRecipient(){
    this.filtersChange.emit(this.filters);
  }

  clearFilters(){
    this.filters.clearFilters();
    this.filtersChange.emit(this.filters);
  }

  generationOptions: SelectOption[] = [];

  formatOptions: SelectOption[] = [
    {value: 1, label: "XLSX"},
    {value: 2, label: "PDF"},
    {value: 3, label: "CSV"}
  ];

  constructor(private translateService : TranslateService) {
    this.translateService.get('filters').subscribe(translations => {
      const filterTranslations = translations;
    });
  }

  ngOnInit(): void {

  }

  
}
