import { Component, EventEmitter, Input, Output, SimpleChanges } from '@angular/core';
import { TranslateService } from '@ngx-translate/core';
import { Filters } from '../../models/Filters';
import { SelectOption } from '../../models/SelectOption';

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

  filterDescription(){
    this.filtersChange.emit(this.filters);
  }

  clearFilters(){
    this.filters.clearFilters();
    this.filtersChange.emit(this.filters);
  }

  constructor(private translateService : TranslateService) {
    this.translateService.get('filters').subscribe(translations => {
      const filterTranslations = translations;
    });
  }

  ngOnInit(): void {

  }

  
}
