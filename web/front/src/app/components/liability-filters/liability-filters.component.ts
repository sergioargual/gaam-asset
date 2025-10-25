import { Component, EventEmitter, Input, Output } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import { Filters } from '../../models/Filters';
import { SelectOption } from '../../models/SelectOption';
import { LiabilityFilters } from '../../models/LiabilityFilters';

@Component({
  selector: 'app-liability-filters',
  templateUrl: './liability-filters.component.html',
  styleUrl: './liability-filters.component.css'
})
export class LiabilityFiltersComponent {

  
  @Input()
  filters!: LiabilityFilters

  @Output()
  filtersChange = new EventEmitter<LiabilityFilters>();

  public onLiabilityTypeValueChange(value: any){
    this.filters.liabilityTypeCod.setValue = Math.floor(value);
    this.filtersChange.emit(this.filters);
  }

  filterDescription(){
    this.filtersChange.emit(this.filters);
  }

  clearFilters(){
    this.filters.clearFilters();
    this.filtersChange.emit(this.filters);
  }

  liabilityTypeOptions: SelectOption[] = [];

  constructor(private translateService : TranslateService) {
    this.translateService.get('filters').subscribe(translations => {
      const filterTranslations = translations;

      this.liabilityTypeOptions = [
        { value: 1, label: filterTranslations['O'] },
        { value: 2, label: filterTranslations['OF'] },
        { value: 3, label: filterTranslations['OFT'] },
        { value: 4, label: filterTranslations['OPC'] },
        { value: 5, label: filterTranslations['FE'] },
        { value: 6, label: filterTranslations['P'] },
        { value: 7, label: filterTranslations['PLP'] },
        { value: 8, label: filterTranslations['REP'] },
        { value: 9, label: filterTranslations['RGA'] },
        { value: 10, label: filterTranslations['OLC'] },
        { value: 11, label: filterTranslations['GA'] },
        { value: 12, label: filterTranslations['CF'] },
        { value: 13, label: filterTranslations['OC'] },
        { value: 14, label: filterTranslations['GE'] }

      ];
    });
  }

  ngOnInit(): void {}

}
