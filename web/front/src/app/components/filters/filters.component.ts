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

  public onAssetTypeValueChange(value: any){
    this.filters.assetType.setValue = Math.floor(value);
    this.filtersChange.emit(this.filters);
  }
  public onSectorValueChange(value: any){
    this.filters.sector.setValue = Math.floor(value);
    this.filtersChange.emit(this.filters);
  }
  public onMarketValueChange(value: any){
    this.filters.market.setValue = Math.floor(value);
    this.filtersChange.emit(this.filters);
  }

  filterDescription(){
    this.filtersChange.emit(this.filters);
  }

  clearFilters(){
    this.filters.clearFilters();
    this.filtersChange.emit(this.filters);
  }

  sectorOptions: SelectOption[] = [];

  marketOptions: SelectOption[] = [];

  assetTypeOptions: SelectOption[] = [];

  constructor(private translateService : TranslateService) {
    this.translateService.get('filters').subscribe(translations => {
      const filterTranslations = translations;

      this.assetTypeOptions = [
        { value: 1, label: filterTranslations['fixAsset'] },
        { value: 2, label: filterTranslations['variableAsset'] }
      ];
    });
  }

  ngOnInit(): void {}

  
}
