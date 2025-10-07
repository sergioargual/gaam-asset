import { Component, EventEmitter, Input, Output, SimpleChanges } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import { Bucket } from 'src/app/models/Bucket';
import { Drive } from 'src/app/models/Drive';
import { Filters } from 'src/app/models/Filters';
import { SelectOption } from 'src/app/models/SelectOption';
import { BucketService } from 'src/app/services/bucket.service';
import { DriveService } from 'src/app/services/drive.service';

@Component({
  selector: 'app-filters',
  templateUrl: './filters.component.html',
  styleUrls: ['./filters.component.scss']
})
export class FiltersComponent {

  @Input()
  filters!: Filters

  @Output()
  filtersChange = new EventEmitter<Filters>();

  generationOptions: SelectOption[] = [];

  formatOptions: SelectOption[] = [
    {value: 1, label: "XLSX"},
    {value: 2, label: "PDF"},
    {value: 3, label: "CSV"}
  ];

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

  constructor(private bucketService: BucketService, private driveService: DriveService, private translateService : TranslateService) {
    this.translateService.get('filters').subscribe(translations => {
      const filterTranslations = translations;
  
      this.generationOptions = [
        { value: 1, label: filterTranslations['generationFull'] },
        { value: 2, label: filterTranslations['generationStore'] },
        { value: 3, label: filterTranslations['generationSector'] },
        { value: 4, label: filterTranslations['generationStoreSector'] }
      ];
  
      this.mailOptions = [
        { value: 1, label: filterTranslations['yes'] },
        { value: 2, label: filterTranslations['no'] }
      ];
  
      this.stateOptions = [
        { value: 1, label: filterTranslations['accepted'] },
        { value: 2, label: filterTranslations['rejected'] },
        { value: 3, label: filterTranslations['pending'] }
      ];
    });
  }

  ngOnInit(): void {
    if (this.filters.bucket.active) {
      this.loadBuckets();
    }

    if (this.filters.drive.active) {
      this.loadDrives();
    }
  }

  private loadBuckets(): void {
    this.bucketService.getAllBuckets().subscribe((buckets: Bucket[]) => {
      this.bucketOptions = buckets.map((bucket): SelectOption => {
        return {
          label: bucket.desc,
          value: bucket.id as number
        };
      });
    });
  }

  private loadDrives(): void {
    this.driveService.getAllDrives().subscribe((drives: Drive[]) => {
      this.driveOptions = drives.map((drive): SelectOption => {
        return {
          label: drive.desc,
          value: drive.id as number
        };
      });
    });
  }
}
